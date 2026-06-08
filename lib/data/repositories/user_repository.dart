import '../dao/user_dao.dart';
import '../models/user_entity.dart';

class UserRepository {
  final UserDao userDao;

  UserRepository(this.userDao);

  Future<int> registerUser(UserEntity user) async {
    return await userDao.insertUser(user);
  }

  Future<UserEntity?> login(String email, String password) async {
    return await userDao.loginUser(email, password);
  }

  Future<UserEntity?> getUserByEmail(String email) async {
    return await userDao.getUserByEmail(email);
  }

  Future<int> updateUser(UserEntity user) async {
    return await userDao.updateUser(user);
  }

  Future<List<UserEntity>> getAllUsers() async {
    return await userDao.getAllUsers();
  }
}