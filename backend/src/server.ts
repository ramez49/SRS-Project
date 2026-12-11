import http from 'http';
import { createApp } from './app';
import { pool } from './config/database';
import { env } from './config/env';
import { logger } from './config/logger';
import { initSocketServer } from './realtime/socket';

const { app, chatService } = createApp();
const server = http.createServer(app);

initSocketServer(server, pool, chatService);

server.listen(env.PORT, () => {
  logger.info({ port: env.PORT, env: env.NODE_ENV }, 'HIRAFY backend server listening');
});
