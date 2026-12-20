USE [delivery]
GO
/****** Object:  Table [dbo].[appointments]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[appointments](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[idBranch] [smallint] NULL,
	[name] [varchar](10) NULL,
	[phone] [varchar](10) NULL,
	[time] [time](7) NULL,
	[date] [date] NULL,
	[idService] [smallint] NULL,
	[appeared] [bit] NULL,
 CONSTRAINT [PK__appointm__3214EC07D5824633] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Branches]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Branches](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[name] [varchar](20) NULL,
	[city] [varchar](20) NULL,
	[address] [varchar](20) NULL,
	[openTime] [time](7) NULL,
	[closeTime] [time](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DeliveringPackage]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DeliveringPackage](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[weight] [smallint] NOT NULL,
	[deliverDate] [date] NULL,
	[destinationAddress] [varchar](20) NOT NULL,
	[destinationCity] [varchar](20) NOT NULL,
	[receiveName] [varchar](10) NULL,
	[priceId] [smallint] NULL,
	[price] [smallint] NULL,
	[deliversId] [smallint] NULL,
	[recivEmail] [varchar](20) NULL,
	[reciveSms] [varchar](10) NULL,
	[reciveAddress] [varchar](20) NULL,
	[discountPrice] [smallint] NULL,
 CONSTRAINT [PK__Deliveri__3214EC07131646E6] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[delivers]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[delivers](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[name] [varchar](10) NOT NULL,
	[address] [varchar](20) NULL,
	[city] [varchar](10) NULL,
	[country] [varchar](10) NULL,
	[email] [varchar](20) NULL,
	[phone] [varchar](10) NULL,
	[fax] [varchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RecivesPackage]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RecivesPackage](
	[Id] [smallint] NOT NULL,
	[recivedDate] [date] NULL,
	[collectionDate] [date] NULL,
	[presentedID] [bit] NULL,
	[recivedPackage] [bit] NULL,
	[collectedPackage] [bit] NULL,
	[packegeId] [smallint] NULL,
 CONSTRAINT [PK__RecivesP__7C378770DF72554B] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ServicesBanch]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ServicesBanch](
	[Id] [smallint] NOT NULL,
	[idService] [smallint] NULL,
	[idBranch] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ServicesType]    Script Date: 26/03/2025 16:08:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ServicesType](
	[Id] [smallint] NOT NULL,
	[name] [varchar](20) NULL,
	[appointments] [bit] NULL,
	[serviceTime] [time](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[appointments] ON 
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (2, 1, N'ברוך', NULL, CAST(N'10:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (3, 1, N'גד', NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (4, 1, N'דניאל', NULL, CAST(N'10:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (5, 1, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (6, 1, NULL, NULL, CAST(N'11:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (7, 1, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (8, 1, NULL, NULL, CAST(N'11:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (9, 1, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (10, 1, NULL, NULL, CAST(N'12:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (11, 1, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (12, 1, NULL, NULL, CAST(N'12:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (13, 1, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (14, 1, NULL, NULL, CAST(N'13:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (15, 1, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (16, 1, NULL, NULL, CAST(N'13:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (17, 1, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (18, 1, NULL, NULL, CAST(N'14:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (19, 1, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (20, 1, NULL, NULL, CAST(N'14:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (21, 1, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (22, 1, NULL, NULL, CAST(N'15:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (23, 1, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (24, 1, NULL, NULL, CAST(N'15:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (25, 1, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (26, 1, NULL, NULL, CAST(N'16:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (27, 1, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (28, 1, NULL, NULL, CAST(N'16:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (29, 1, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (30, 1, NULL, NULL, CAST(N'17:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (31, 1, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (32, 1, NULL, NULL, CAST(N'17:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (33, 1, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (34, 1, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (35, 1, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (36, 1, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (37, 1, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (38, 1, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (39, 1, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (40, 1, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (41, 1, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (42, 1, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (43, 1, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (44, 1, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (45, 1, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (46, 1, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (47, 1, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (48, 1, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (49, 1, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (50, 1, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (51, 1, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (52, 1, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (53, 1, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (54, 1, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (55, 1, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (56, 1, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (57, 1, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (58, 1, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (59, 1, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (60, 1, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (61, 1, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (62, 1, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (63, 1, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (64, 1, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (65, 1, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (66, 1, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (67, 1, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (68, 1, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (69, 1, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (70, 1, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (71, 1, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (72, 1, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (73, 1, NULL, NULL, CAST(N'16:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (74, 1, NULL, NULL, CAST(N'16:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (75, 1, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (76, 1, NULL, NULL, CAST(N'17:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (77, 1, NULL, NULL, CAST(N'17:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (78, 1, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (79, 1, NULL, NULL, CAST(N'17:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (80, 1, NULL, NULL, CAST(N'17:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (81, 1, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (82, 1, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (83, 1, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (84, 1, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (85, 1, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (86, 1, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (87, 1, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (88, 1, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (89, 1, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (90, 1, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (91, 1, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (92, 1, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (93, 1, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (94, 1, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (95, 1, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (96, 1, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (97, 1, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (98, 1, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (99, 1, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (100, 1, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (101, 1, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (102, 1, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (103, 1, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (104, 1, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (105, 1, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (106, 1, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (107, 1, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (108, 1, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (109, 1, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (110, 1, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (111, 1, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (112, 1, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (113, 1, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (114, 1, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (115, 1, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (116, 1, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (117, 1, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (118, 1, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (119, 1, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (120, 1, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (121, 1, NULL, NULL, CAST(N'16:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (122, 1, NULL, NULL, CAST(N'16:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (123, 1, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (124, 1, NULL, NULL, CAST(N'17:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (125, 1, NULL, NULL, CAST(N'17:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (126, 1, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (127, 1, NULL, NULL, CAST(N'17:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (128, 1, NULL, NULL, CAST(N'17:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (129, 9, NULL, NULL, CAST(N'09:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (130, 9, NULL, NULL, CAST(N'09:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (131, 9, NULL, NULL, CAST(N'09:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (132, 9, NULL, NULL, CAST(N'09:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (133, 9, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (134, 9, NULL, NULL, CAST(N'10:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (135, 9, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (136, 9, NULL, NULL, CAST(N'10:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (137, 9, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (138, 9, NULL, NULL, CAST(N'11:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (139, 9, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (140, 9, NULL, NULL, CAST(N'11:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (141, 9, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (142, 9, NULL, NULL, CAST(N'12:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (143, 9, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (144, 9, NULL, NULL, CAST(N'12:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (145, 9, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (146, 9, NULL, NULL, CAST(N'13:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (147, 9, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (148, 9, NULL, NULL, CAST(N'13:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (149, 9, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (150, 9, NULL, NULL, CAST(N'14:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (151, 9, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (152, 9, NULL, NULL, CAST(N'14:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (153, 9, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (154, 9, NULL, NULL, CAST(N'15:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (155, 9, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (156, 9, NULL, NULL, CAST(N'15:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (157, 9, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (158, 9, NULL, NULL, CAST(N'16:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (159, 9, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (160, 9, NULL, NULL, CAST(N'16:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (161, 9, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (162, 9, NULL, NULL, CAST(N'17:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (163, 9, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (164, 9, NULL, NULL, CAST(N'17:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (165, 9, NULL, NULL, CAST(N'09:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (166, 9, NULL, NULL, CAST(N'09:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (167, 9, NULL, NULL, CAST(N'09:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (168, 9, NULL, NULL, CAST(N'09:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (169, 9, NULL, NULL, CAST(N'09:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (170, 9, NULL, NULL, CAST(N'09:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (171, 9, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (172, 9, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (173, 9, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (174, 9, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (175, 9, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (176, 9, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (177, 9, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (178, 9, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (179, 9, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (180, 9, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (181, 9, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (182, 9, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (183, 9, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (184, 9, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (185, 9, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (186, 9, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (187, 9, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (188, 9, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (189, 9, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (190, 9, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (191, 9, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (192, 9, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (193, 9, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (194, 9, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (195, 9, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (196, 9, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (197, 9, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (198, 9, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (199, 9, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (200, 9, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (201, 9, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (202, 9, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (203, 9, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (204, 9, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (205, 9, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (206, 9, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (207, 9, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (208, 9, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (209, 9, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (210, 9, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (211, 9, NULL, NULL, CAST(N'16:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (212, 9, NULL, NULL, CAST(N'16:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (213, 9, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (214, 9, NULL, NULL, CAST(N'17:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (215, 9, NULL, NULL, CAST(N'17:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (216, 9, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (217, 9, NULL, NULL, CAST(N'17:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (218, 9, NULL, NULL, CAST(N'17:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (219, 9, NULL, NULL, CAST(N'09:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (220, 9, NULL, NULL, CAST(N'09:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (221, 9, NULL, NULL, CAST(N'09:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (222, 9, NULL, NULL, CAST(N'09:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (223, 9, NULL, NULL, CAST(N'09:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (224, 9, NULL, NULL, CAST(N'09:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (225, 9, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (226, 9, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (227, 9, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (228, 9, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (229, 9, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (230, 9, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (231, 9, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (232, 9, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (233, 9, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (234, 9, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (235, 9, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (236, 9, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (237, 9, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (238, 9, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (239, 9, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (240, 9, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (241, 9, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (242, 9, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (243, 9, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (244, 9, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (245, 9, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (246, 9, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (247, 9, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (248, 9, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (249, 9, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (250, 9, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (251, 9, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (252, 9, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (253, 9, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (254, 9, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (255, 9, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (256, 9, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (257, 9, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (258, 9, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (259, 9, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (260, 9, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (261, 9, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (262, 9, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (263, 9, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (264, 9, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (265, 9, NULL, NULL, CAST(N'16:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (266, 9, NULL, NULL, CAST(N'16:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (267, 9, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (268, 9, NULL, NULL, CAST(N'17:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (269, 9, NULL, NULL, CAST(N'17:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (270, 9, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (271, 9, NULL, NULL, CAST(N'17:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (272, 9, NULL, NULL, CAST(N'17:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (273, 10, NULL, NULL, CAST(N'09:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (274, 10, NULL, NULL, CAST(N'09:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (275, 10, NULL, NULL, CAST(N'09:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (276, 10, NULL, NULL, CAST(N'09:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (277, 10, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (278, 10, NULL, NULL, CAST(N'10:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (279, 10, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (280, 10, NULL, NULL, CAST(N'10:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (281, 10, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (282, 10, NULL, NULL, CAST(N'11:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (283, 10, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (284, 10, NULL, NULL, CAST(N'11:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (285, 10, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (286, 10, NULL, NULL, CAST(N'12:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (287, 10, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (288, 10, NULL, NULL, CAST(N'12:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (289, 10, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (290, 10, NULL, NULL, CAST(N'13:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (291, 10, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (292, 10, NULL, NULL, CAST(N'13:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (293, 10, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (294, 10, NULL, NULL, CAST(N'14:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (295, 10, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (296, 10, NULL, NULL, CAST(N'14:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (297, 11, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (298, 11, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (299, 11, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (300, 11, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (301, 11, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (302, 11, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (303, 11, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (304, 11, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (305, 11, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (306, 11, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (307, 11, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (308, 11, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (309, 11, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (310, 11, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (311, 11, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (312, 11, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (313, 11, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (314, 11, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (315, 11, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (316, 11, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (317, 11, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (318, 11, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (319, 11, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (320, 11, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (321, 11, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (322, 11, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (323, 11, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (324, 11, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (325, 11, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (326, 11, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (327, 11, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (328, 11, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (329, 11, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (330, 11, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (331, 11, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (332, 11, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (333, 11, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (334, 11, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (335, 11, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (336, 11, NULL, NULL, CAST(N'16:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (337, 11, NULL, NULL, CAST(N'16:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (338, 11, NULL, NULL, CAST(N'16:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (339, 11, NULL, NULL, CAST(N'17:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (340, 11, NULL, NULL, CAST(N'17:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (341, 11, NULL, NULL, CAST(N'17:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (342, 11, NULL, NULL, CAST(N'17:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (343, 11, NULL, NULL, CAST(N'17:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (344, 11, NULL, NULL, CAST(N'17:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (345, 11, NULL, NULL, CAST(N'18:00:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (346, 11, NULL, NULL, CAST(N'18:10:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (347, 11, NULL, NULL, CAST(N'18:20:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (348, 11, NULL, NULL, CAST(N'18:30:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (349, 11, NULL, NULL, CAST(N'18:40:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (350, 11, NULL, NULL, CAST(N'18:50:00' AS Time), CAST(N'2025-03-26' AS Date), 3, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (351, 12, NULL, NULL, CAST(N'08:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (352, 12, NULL, NULL, CAST(N'08:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (353, 12, NULL, NULL, CAST(N'08:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (354, 12, NULL, NULL, CAST(N'08:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (355, 12, NULL, NULL, CAST(N'09:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (356, 12, NULL, NULL, CAST(N'09:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (357, 12, NULL, NULL, CAST(N'09:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (358, 12, NULL, NULL, CAST(N'09:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (359, 12, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (360, 12, NULL, NULL, CAST(N'10:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (361, 12, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (362, 12, NULL, NULL, CAST(N'10:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (363, 12, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (364, 12, NULL, NULL, CAST(N'11:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (365, 12, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (366, 12, NULL, NULL, CAST(N'11:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (367, 12, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (368, 12, NULL, NULL, CAST(N'12:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (369, 12, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (370, 12, NULL, NULL, CAST(N'12:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (371, 12, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (372, 12, NULL, NULL, CAST(N'13:15:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (373, 12, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (374, 12, NULL, NULL, CAST(N'13:45:00' AS Time), CAST(N'2025-03-26' AS Date), 1, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (375, 13, NULL, NULL, CAST(N'10:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (376, 13, NULL, NULL, CAST(N'10:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (377, 13, NULL, NULL, CAST(N'10:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (378, 13, NULL, NULL, CAST(N'10:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (379, 13, NULL, NULL, CAST(N'10:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (380, 13, NULL, NULL, CAST(N'10:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (381, 13, NULL, NULL, CAST(N'11:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (382, 13, NULL, NULL, CAST(N'11:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (383, 13, NULL, NULL, CAST(N'11:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (384, 13, NULL, NULL, CAST(N'11:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (385, 13, NULL, NULL, CAST(N'11:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (386, 13, NULL, NULL, CAST(N'11:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (387, 13, NULL, NULL, CAST(N'12:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (388, 13, NULL, NULL, CAST(N'12:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (389, 13, NULL, NULL, CAST(N'12:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (390, 13, NULL, NULL, CAST(N'12:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (391, 13, NULL, NULL, CAST(N'12:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (392, 13, NULL, NULL, CAST(N'12:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (393, 13, NULL, NULL, CAST(N'13:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (394, 13, NULL, NULL, CAST(N'13:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (395, 13, NULL, NULL, CAST(N'13:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (396, 13, NULL, NULL, CAST(N'13:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (397, 13, NULL, NULL, CAST(N'13:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (398, 13, NULL, NULL, CAST(N'13:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (399, 13, NULL, NULL, CAST(N'14:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (400, 13, NULL, NULL, CAST(N'14:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (401, 13, NULL, NULL, CAST(N'14:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (402, 13, NULL, NULL, CAST(N'14:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (403, 13, NULL, NULL, CAST(N'14:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (404, 13, NULL, NULL, CAST(N'14:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (405, 13, NULL, NULL, CAST(N'15:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (406, 13, NULL, NULL, CAST(N'15:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (407, 13, NULL, NULL, CAST(N'15:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (408, 13, NULL, NULL, CAST(N'15:30:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (409, 13, NULL, NULL, CAST(N'15:40:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (410, 13, NULL, NULL, CAST(N'15:50:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (411, 13, NULL, NULL, CAST(N'16:00:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (412, 13, NULL, NULL, CAST(N'16:10:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
INSERT [dbo].[appointments] ([Id], [idBranch], [name], [phone], [time], [date], [idService], [appeared]) VALUES (413, 13, NULL, NULL, CAST(N'16:20:00' AS Time), CAST(N'2025-03-26' AS Date), 2, 0)
GO
SET IDENTITY_INSERT [dbo].[appointments] OFF
GO
SET IDENTITY_INSERT [dbo].[Branches] ON 
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (1, N'פארן', N'ירושלים', N'פארן 1', CAST(N'10:00:00' AS Time), CAST(N'18:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (9, N'בוכרים', N'ירושלים', N'בוכרים 20', CAST(N'09:00:00' AS Time), CAST(N'18:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (10, N'שטנר', N'ירושלים', N'שטנר 5', CAST(N'09:00:00' AS Time), CAST(N'15:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (11, N'יפו', N'ירושלים', N'יפו 217', CAST(N'10:00:00' AS Time), CAST(N'19:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (12, N'המרפא', N'ירושלים', N'המרפא 1', CAST(N'08:00:00' AS Time), CAST(N'14:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (13, N'מבשרת ציון', N'מבשרת ציון', N'מבשרת 1', CAST(N'10:00:00' AS Time), CAST(N'16:30:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (14, N'רחביה', N'ירושלים', N'רחביה 7 ', CAST(N'12:00:00' AS Time), CAST(N'20:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (17, N'בית חנינא', N'ירושלים', N'דרך חנינא', CAST(N'11:00:00' AS Time), CAST(N'17:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (18, N'סילוואן', N'ירושלים', N'אל ערבסיא1', CAST(N'10:30:00' AS Time), CAST(N'15:30:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (19, N'דרך קדם', N'מעלה אדומים', N'דרך קדם 1', CAST(N'10:00:00' AS Time), CAST(N'19:00:00' AS Time))
GO
INSERT [dbo].[Branches] ([Id], [name], [city], [address], [openTime], [closeTime]) VALUES (20, N'נווה שאנן', N'חיפה', N'נווה שאנן 34', CAST(N'10:00:00' AS Time), CAST(N'18:00:00' AS Time))
GO
SET IDENTITY_INSERT [dbo].[Branches] OFF
GO
SET IDENTITY_INSERT [dbo].[DeliveringPackage] ON 
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (1, 100, CAST(N'2025-03-03' AS Date), N'פארן 7', N'ירושלים', N'אהרון כהן', NULL, 47, 1, NULL, NULL, NULL, 44)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (2, 150, CAST(N'2025-01-25' AS Date), N'בוכרים 12', N'ירושלים', N'ברוך לוי', NULL, 75, 1, NULL, NULL, NULL, 71)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (3, 200, CAST(N'2025-02-02' AS Date), N'דרך קדם 1', N'מעלה אדומים', N'גדליה הירש', NULL, NULL, 4, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (4, 150, CAST(N'2025-01-03' AS Date), N'בוכרים 12', N'ירושלים', NULL, NULL, 75, 5, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (7, 200, CAST(N'2025-01-03' AS Date), N'בוכרים12', N'ירושלים', N'גדעון', NULL, 100, 1, NULL, NULL, NULL, 95)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (8, 125, CAST(N'2025-01-02' AS Date), N'פארן 7', N'ירושלים', N'אריה', NULL, 62, 6, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (9, 250, NULL, N'פארן 7', N'ירושלים', NULL, NULL, 125, 1, NULL, NULL, NULL, 118)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (10, 260, NULL, N'gg', N'gg', NULL, NULL, 130, 1, NULL, NULL, NULL, 123)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (11, 300, NULL, N'פארן 7', N'ירושלים', NULL, NULL, 150, 1, NULL, NULL, NULL, 142)
GO
INSERT [dbo].[DeliveringPackage] ([Id], [weight], [deliverDate], [destinationAddress], [destinationCity], [receiveName], [priceId], [price], [deliversId], [recivEmail], [reciveSms], [reciveAddress], [discountPrice]) VALUES (13, 400, NULL, N'פארן 7', N'ירושלים', NULL, NULL, 200, 1, NULL, NULL, NULL, 190)
GO
SET IDENTITY_INSERT [dbo].[DeliveringPackage] OFF
GO
SET IDENTITY_INSERT [dbo].[delivers] ON 
GO
INSERT [dbo].[delivers] ([Id], [name], [address], [city], [country], [email], [phone], [fax]) VALUES (1, N'אהרון', N'רחוב הדוגמה 1', N'ירושלים', N'ישראל', N'courier1@example.com', N'0500000001', NULL)
GO
INSERT [dbo].[delivers] ([Id], [name], [address], [city], [country], [email], [phone], [fax]) VALUES (4, N'בניהו', N'רחוב הדוגמה 4', N'ירושלים', N'ישראל', N'courier4@example.com', N'0500000004', NULL)
GO
INSERT [dbo].[delivers] ([Id], [name], [address], [city], [country], [email], [phone], [fax]) VALUES (5, N'elisheva', N'sample st 5', N'jerusalem', N'israel', N'courier5@example.com', N'0500000005', NULL)
GO
INSERT [dbo].[delivers] ([Id], [name], [address], [city], [country], [email], [phone], [fax]) VALUES (6, N'shoshi', N'sample st 6', N'jerusalem', N'israel', N'courier6@example.com', N'0500000006', NULL)
GO
SET IDENTITY_INSERT [dbo].[delivers] OFF
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (1, CAST(N'2025-03-25' AS Date), CAST(N'2025-03-10' AS Date), 1, 1, 0, 1)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (2, CAST(N'2025-03-25' AS Date), CAST(N'2025-03-10' AS Date), 1, 1, 0, 2)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (3, CAST(N'2025-03-07' AS Date), CAST(N'2025-03-10' AS Date), NULL, NULL, 0, 3)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (4, CAST(N'2025-03-08' AS Date), CAST(N'2025-03-10' AS Date), 1, NULL, 0, 4)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (5, CAST(N'2025-03-25' AS Date), CAST(N'2025-03-10' AS Date), NULL, 1, 0, 7)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (6, NULL, CAST(N'2025-03-10' AS Date), NULL, NULL, 0, 8)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (7, CAST(N'2025-03-25' AS Date), CAST(N'2025-03-10' AS Date), NULL, 1, 0, 9)
GO
INSERT [dbo].[RecivesPackage] ([Id], [recivedDate], [collectionDate], [presentedID], [recivedPackage], [collectedPackage], [packegeId]) VALUES (8, CAST(N'2025-03-25' AS Date), CAST(N'2025-03-24' AS Date), NULL, 1, 0, 9)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (1, 1, 1)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (2, 2, 9)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (3, 2, 1)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (4, 1, 9)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (5, 3, 11)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (6, 3, 1)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (7, 3, 9)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (8, 1, 12)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (9, 2, 13)
GO
INSERT [dbo].[ServicesBanch] ([Id], [idService], [idBranch]) VALUES (10, 1, 10)
GO
INSERT [dbo].[ServicesType] ([Id], [name], [appointments], [serviceTime]) VALUES (1, N'bank', 1, CAST(N'00:15:00' AS Time))
GO
INSERT [dbo].[ServicesType] ([Id], [name], [appointments], [serviceTime]) VALUES (2, N'קבלת מוצרים', 1, CAST(N'00:10:00' AS Time))
GO
INSERT [dbo].[ServicesType] ([Id], [name], [appointments], [serviceTime]) VALUES (3, N'שליחת מוצרים', 1, CAST(N'00:10:00' AS Time))
GO
ALTER TABLE [dbo].[appointments] ADD  DEFAULT ('false') FOR [appeared]
GO
ALTER TABLE [dbo].[appointments]  WITH CHECK ADD  CONSTRAINT [FK__appointme__idBra__48CFD27E] FOREIGN KEY([idBranch])
REFERENCES [dbo].[Branches] ([Id])
GO
ALTER TABLE [dbo].[appointments] CHECK CONSTRAINT [FK__appointme__idBra__48CFD27E]
GO
ALTER TABLE [dbo].[appointments]  WITH CHECK ADD  CONSTRAINT [FK__appointme__idSer__236943A5] FOREIGN KEY([idService])
REFERENCES [dbo].[ServicesBanch] ([Id])
GO
ALTER TABLE [dbo].[appointments] CHECK CONSTRAINT [FK__appointme__idSer__236943A5]
GO
ALTER TABLE [dbo].[DeliveringPackage]  WITH CHECK ADD  CONSTRAINT [FK__Deliverin__deliv__503BEA1C] FOREIGN KEY([deliversId])
REFERENCES [dbo].[delivers] ([Id])
GO
ALTER TABLE [dbo].[DeliveringPackage] CHECK CONSTRAINT [FK__Deliverin__deliv__503BEA1C]
GO
ALTER TABLE [dbo].[RecivesPackage]  WITH CHECK ADD FOREIGN KEY([packegeId])
REFERENCES [dbo].[DeliveringPackage] ([Id])
GO
ALTER TABLE [dbo].[ServicesBanch]  WITH CHECK ADD FOREIGN KEY([idBranch])
REFERENCES [dbo].[Branches] ([Id])
GO
ALTER TABLE [dbo].[ServicesBanch]  WITH CHECK ADD FOREIGN KEY([idService])
REFERENCES [dbo].[ServicesType] ([Id])
GO
