import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  String name = 'Tom Hardy';
  String bio = 'Actor';
  int age = 43; 
  String city = 'London, UK'; 
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE8F5E9), 
      appBar: AppBar(
        title: Text(
          'Profile', 
          style: TextStyle(
            fontFamily: 'Roboto', 
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ), 
        backgroundColor: Color(0xFF2E7D32), 
        centerTitle: true,
        leading: IconButton(
          onPressed: () {}, 
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {}, 
            icon: Icon(Icons.menu, color: Colors.white),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/images/images.png'),
            ),
            SizedBox(height: 16),
            Text(
              name,
              style: TextStyle(
                fontSize: 24, 
                fontFamily: 'Roboto', 
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20), 
              ),
            ),
            SizedBox(height: 4),
            Text(
              '$age years', 
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Roboto', 
                color: Color(0xFF388E3C), 
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 4),
            Text(
              city, 
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Roboto', 
                color: Color(0xFF43A047), 
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                bio,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'Roboto', 
                  color: Color(0xFF2E7D32),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            SizedBox(height: 20),
            
            
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Text(
                    'Interests',
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildInterestChip('Acting'),
                      SizedBox(width: 8),
                      _buildInterestChip('Sports'),
                      SizedBox(width: 8),
                      _buildInterestChip('Travel'),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildInterestChip('Photography'),
                      SizedBox(width: 8),
                      _buildInterestChip('Music'),
                    ],
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.camera_alt),
                  iconSize: 30,
                  color: Color(0xFF2E7D32),
                  onPressed: () {},
                ),
                SizedBox(width: 12),
                IconButton(
                  icon: Icon(Icons.alternate_email),
                  iconSize: 30,
                  color: Color(0xFF388E3C),
                  onPressed: () {},
                ),
                SizedBox(width: 12),
                IconButton(
                  icon: Icon(Icons.videocam),
                  iconSize: 30,
                  color: Color(0xFF43A047),
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {}, 
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2E7D32), 
                foregroundColor: Colors.white, 
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Follow', 
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInterestChip(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFFC8E6C9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFF2E7D32), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontFamily: 'Roboto',
          color: Color(0xFF1B5E20),
        ),
      ),
    );
  }
}