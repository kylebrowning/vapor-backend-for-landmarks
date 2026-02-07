import Fluent

struct SeedLandmarks: AsyncMigration {
    func prepare(on database: Database) async throws {
        let landmarks = [
            LandmarkModel(
                name: "Turtle Rock",
                location: "Twentynine Palms, California",
                description: "Nestled in the heart of Joshua Tree National Park, Turtle Rock is a massive granite formation that resembles a turtle. The surrounding desert landscape offers stunning views and excellent rock climbing opportunities.",
                imageName: "turtlerock",
                isFeatured: true,
                category: .mountains
            ),
            LandmarkModel(
                name: "Silver Salmon Creek",
                location: "Lake Clark National Park, Alaska",
                description: "A pristine wilderness area where brown bears gather to fish for salmon. The creek winds through coastal meadows with views of volcanic peaks in the distance.",
                imageName: "silversalmoncreek",
                isFeatured: false,
                category: .lakes
            ),
            LandmarkModel(
                name: "Chilkoot Trail",
                location: "Skagway, Alaska",
                description: "A historic trail following the path of gold rush miners from coastal Alaska through the mountains into Canada's Yukon Territory. The 33-mile trek passes through rainforest, alpine tundra, and boreal forest.",
                imageName: "chilkoottrail",
                isFeatured: false,
                category: .mountains
            ),
            LandmarkModel(
                name: "St. Mary Lake",
                location: "Glacier National Park, Montana",
                description: "A stunning glacial lake surrounded by towering peaks in Glacier National Park. The turquoise waters reflect the dramatic mountain scenery, making it one of the most photographed locations in Montana.",
                imageName: "stmarylake",
                isFeatured: true,
                category: .lakes
            ),
            LandmarkModel(
                name: "Twin Lake",
                location: "Wrangell-St. Elias National Park, Alaska",
                description: "A remote pair of connected lakes deep in America's largest national park. Accessible only by bush plane, Twin Lake offers unparalleled solitude surrounded by glaciers and rugged peaks.",
                imageName: "twinlake",
                isFeatured: false,
                category: .lakes
            ),
            LandmarkModel(
                name: "Lake McDonald",
                location: "Glacier National Park, Montana",
                description: "The largest lake in Glacier National Park, known for its crystal-clear waters and colorful rocks visible along the shoreline. Surrounded by dense cedar and hemlock forests with mountain peaks rising above.",
                imageName: "lakemcdonald",
                isFeatured: false,
                category: .lakes
            ),
            LandmarkModel(
                name: "Charley Rivers",
                location: "Yukon-Charley Rivers National Preserve, Alaska",
                description: "Wild rivers cutting through the Alaskan interior, offering some of the best wilderness float trips in North America. The preserve protects 115 miles of the Yukon River and the entire Charley River basin.",
                imageName: "charleyrivers",
                isFeatured: true,
                category: .mountains
            ),
        ]

        for landmark in landmarks {
            try await landmark.save(on: database)
        }
    }

    func revert(on database: Database) async throws {
        try await LandmarkModel.query(on: database).delete()
    }
}
