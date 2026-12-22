const { generateWebpackConfig, merge } = require("shakapacker")
const webpackConfig = generateWebpackConfig()
const webpack = require("webpack")
require("./dotenv")

webpackConfig.plugins.push(
  // Only expose the env vars used by the frontend
  new webpack.EnvironmentPlugin(["PASSWORD_LENGTH", "MAX_SECRET_CHARS"]),
)

module.exports = merge({}, webpackConfig)
