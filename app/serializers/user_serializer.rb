class UserSerializer
  include JSONAPI::Serializer
  attributes :id, :firstname, :lastname, :email, :created_at, :updated_at
end
