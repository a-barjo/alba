package com.example

import scala.concurrent.Future

case class User(id: Int, name: String)

object Service {
  def fetch(id: Int): Future[User] = {
    Future.successful(User(id, "default"))
  }
}
