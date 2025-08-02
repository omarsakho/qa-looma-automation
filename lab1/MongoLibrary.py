from robot.api.deco import keyword
from pymongo import MongoClient

class MongoLibrary:
    def __init__(self):
        self.client = None
        self.db = None

    @keyword("Connect To MongoDB")
    def connect_to_mongodb(self, url):
        self.client = MongoClient(url)

    @keyword("Set Database")
    def set_database(self, db_name):
        self.db = self.client[db_name]

    @keyword("Insert Document")
    def insert_document(self, collection, document):
        return self.db[collection].insert_one(document).inserted_id

    @keyword("Find One Document")
    def find_one_document(self, collection, query):
        return self.db[collection].find_one(query)

    @keyword("Update Document")
    def update_document(self, collection, query, new_values):
        return self.db[collection].update_one(query, {"$set": new_values}).modified_count

    @keyword("Delete Document")
    def delete_document(self, collection, query):
        return self.db[collection].delete_one(query).deleted_count
