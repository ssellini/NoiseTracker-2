export interface Env {
  DB: D1Database;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext): Promise<Response> {
    const url = new URL(request.url);

    // Simple CORS handling
    if (request.method === "OPTIONS") {
      return new Response(null, {
        headers: {
          "Access-Control-Allow-Origin": "*",
          "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
          "Access-Control-Allow-Headers": "Content-Type, Authorization",
        },
      });
    }

    // 1. Auth Check (Simplified for MVP structure)
    // In real MVP: verify JWT via 'jose' or call Auth Provider API
    const authHeader = request.headers.get("Authorization");
    if (!authHeader) {
      // return new Response("Missing Authorization header", { status: 401 });
      // Proceed for now to allow testing setup
    }
    // const userId = decodeJwt(authHeader).sub;
    const userId = "test-user-123"; // Mock

    // Route: POST /sync
    if (request.method === "POST" && url.pathname.endsWith("/sync")) {
      try {
        const data: any = await request.json();

        // Validate input
        if (!data.date || typeof data.avg_db !== 'number') {
           return new Response("Invalid data", { status: 400 });
        }

        // Upsert daily summary
        // Note: D1 syntax for upsert might vary slightly depending on SQLite version
        const stmt = env.DB.prepare(
          `INSERT INTO daily_summaries (user_id, date, avg_db, max_db, exposure_over_80db_min)
           VALUES (?, ?, ?, ?, ?)
           ON CONFLICT(user_id, date) DO UPDATE SET
             avg_db=excluded.avg_db,
             max_db=excluded.max_db,
             exposure_over_80db_min=excluded.exposure_over_80db_min`
        ).bind(userId, data.date, data.avg_db, data.max_db, data.exposure_over_80db_min);

        await stmt.run();

        return new Response(JSON.stringify({ success: true }), {
          status: 200,
          headers: { "Content-Type": "application/json" }
        });
      } catch (e) {
        return new Response(`Error: ${e}`, { status: 500 });
      }
    }

    // Route: GET /stats
    if (request.method === "GET" && url.pathname.endsWith("/stats")) {
       const { results } = await env.DB.prepare(
         "SELECT * FROM daily_summaries WHERE user_id = ? ORDER BY date DESC LIMIT 30"
       ).bind(userId).all();

       return new Response(JSON.stringify(results), {
         headers: { "Content-Type": "application/json" }
       });
    }

    return new Response("Not Found", { status: 404 });
  },
};
