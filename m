Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811394;
	b=JaEKS5DDS/WqxaLCudkGNGT/JsX9RBkfCiNm2St1WGcnGWJdoJAaCsE7iuAV7sFLF1Sv
	 3PWOiDOWaQkHXlKpRxWmQICcsfT7R1ZQE2PDzZGzUJNmhyfZocWZrnLpxmR0dwS6eyMZt
	 yf5LYphNR0WUVLr++4HavetczXm80SUz6gtjSvVZuOuBzwXosXDd+t7tJhRVC6xl3g0AU
	 xG70gTkKu3AR+3xG/0d+/W5Z6BEzRBaREvCffMOyROCPxpcAlLD4YYL1Pktzgcg+1LhNt
	 O7XGhLXWQ9ARSpG3Co4S7LIZAXnF6BoYK9E+OKlZ5pqYjpwLf7HMvFRplYhPqPdWpoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:Organization:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=RiBWq6YYgPwYFvfwP+O/VtWGz7DwrTECxmJBSt/yGrk=;
	b=NTjQJztw4OHBhfmOg4nFCQpET7TuouxGhoVf4TM/VIVResSczXhZ7f+o0Pg54LSrnbj5
	 uU07uMyUU9ky2YGL18x3+do3BRUhSupD0ckIesYixXxvL9SLp92Vf+r3knSsWSNeTfqC8
	 +IcjutZMrlrV/wup69roQnVRynIqCbOFEd1RvVelyW4efax6KGj77UpSPIAqS7dWD2kjB
	 zgS+NYdQI9Xsz2Ojct5sTE4CKtJcjIXJc2OOqzBJt32PAIPoV2BAg4Z1k8NcGuKrkSoJA
	 qiYgI783nGRKs3lbg5Qryh7+0uP7BnUsslUtAhjJbwuLg+POsgFK3CgM1NJBTeVHe/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=culELeZr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ED7606A31D;
	Wed,  9 Dec 2026 10:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04ED7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=culELeZr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796811393; x=1828347393;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=RiBWq6YYgPwYFvfwP+O/VtWGz7DwrTECxmJBSt/yGrk=;
  b=culELeZrS+lZ7//ki2pL5jpsoqtGJ5xps9y2KZMCpsVtDogPAopOZJAV
   qArb+3kgOHFdakI9V8CMIlXhOv71ZVd1CGIL+kj4iUKQWXyq7u+Xp2j/+
   TEjmRKIFFn+Io/ctrrysU44uMctV8OTOdMU9sqPHDZVcB5pXu76pzfR28
   EwxM6BAZJy9yH1wHgpUVqpzL6ZJ9itmYp8ze9YQtLAc8NH2VKxRFWyoZp
   R5FqJe20/S8/WtK8E/e0yyEmp1z4FLIJCWTw67S+5NKEJa7mpZjc448cT
   gxENOq//FiYW6gdetSO1W5iwg0HKWGP1XrQvHCkt1tA7T6PBQDRC4FaZk
   w==;
X-CSE-ConnectionGUID: w/OaI5dpR2ewlUlQ0N+PWA==
X-CSE-MsgGUID: 1enaz9gmRJCTxR2DUN6jFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5782499"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5782499"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:16:33 -0800
X-CSE-ConnectionGUID: M6zeB+wARFiew1Yc5DOhtg==
X-CSE-MsgGUID: 4iLyZXhvQVWbjMU0GGiIlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15044024"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:16:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:16:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:16:31 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.68) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:16:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgs6ldrMuFyacnLW85K3oc/3eQFd4YTXrKutcxGMHabaXBozuB0SKzMGO6Kh/aaC+DShHaanPGcsjUOXoMEYAewEiHpWK3zmDbl4S5TRW9jPptc742KGt4GiNNVzXc5ofzQL4puDWJ8Ot0TnKB/X521S2DnvP0rjaY9L9fG38V1NDGjScr2hN4P8yi4ssHB95Rz6cmWYQfq7mF97mVB16WSfJG3bKud+7I8qEUCnzovdld+IV4n/pp66F4lpZZyRr+vFWBXD3mSw5EChcubppxxZSUCfUZq05z+0yHeNtgC612hnW2W51SNnQJoDnIDs22TAnSK3L3Vwkq1/vuVNHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RiBWq6YYgPwYFvfwP+O/VtWGz7DwrTECxmJBSt/yGrk=;
 b=kSm4/NowIQNgSz6dEE1OzNnNFcbYU7uvBVT7Rn5q/UjUvhMlY1Sn6j+mT/+igKusrDBF4Z4ggG4RYLb83sjjHGj41D0la6mlwfpyjKyyQr9x5DQa7nHdWgb1mxy9D3N25cpLF7XzU2iL2krdc+Vx7uyR4Ga9NAijX/K0JkNxrD1sUB3AoJU9NhXB2AkgWD1IcxsmW6oV3d4xxiq4KYau6H5KZifQBi9Z5YXFC8xUT0DckAG1I6UOlStQW7RfkO04ecwhpGfZfoayQiWFQUpcP33VOSIV/3ePjR3TxGpLy6RXJfJ4iLoNhZDoCuhx4mZK5Z2kQR2EJoJgzWPTOHsjdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH4PR11MB742795.namprd11.prod.outlook.com
 (2603:10b6:610:517::15) by SA3PR11MB7525.namprd11.prod.outlook.com
 (2603:10b6:806:31a::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:16:29 +0000
Received: from CH4PR11MB742795.namprd11.prod.outlook.com
 ([fe80::4bf1:7579:c9da:77d5]) by CH4PR11MB742795.namprd11.prod.outlook.com
 ([fe80::4bf1:7579:c9da:77d5%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:16:29 +0000
Date: Wed, 9 Dec 2026 10:16:20 +0000
From: Giovanni Cabiddu <giovanni.cabiddu@intel.com>
To: Ryan Prinz <rc4d5a@protonmail.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, Zhiqi Song
	<songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S .
 Miller" <davem@davemloft.net>, <qat-linux@intel.com>,
	<linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] crypto: share and use the DH public key range check
Message-ID: <axkqdLwwnqn4lEvB@gcabiddu-mobl.ger.corp.intel.com>
References: <20261204212522.667547-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204212522.667547-1-rc4d5a@protonmail.com>
Organization: Intel Research and Development Ireland Ltd - Co. Reg. #308263 -
 Collinstown Industrial Park, Leixlip, County Kildare - Ireland
X-ClientProxiedBy: DUZPR01CA0017.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::8) To CH4PR11MB742795.namprd11.prod.outlook.com
 (2603:10b6:610:517::15)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH4PR11MB742795:EE_|SA3PR11MB7525:EE_
X-MS-Office365-Filtering-Correlation-Id: 4528eee1-698c-4a1f-75b3-08df55dd7d78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: GumyXR5GyYZV8FASbVRaguu6R3UNI0mXoudd6vBd4hcdufLeCVBr677ifzYjGWDv6V50OKqBmXjElBTb4O0wzE+kEsLF4ZHHyO3cRC+xV1TwEhevadCFOWk699iLLKo36kgqp6EMl0wXH/RjajvvGVHWhYGZ0wq/9tGpqUAs33sSu4hn5oG1kcNXXCmrCjdnch3BcCTTp2rhxoxp0rV7f/xHRvbM4580EchCjTOmdkj48HiS1HTISMQ95mH1nK4fBYjrWGFlZdMh8vhL6wf27MZcEKH+AkEACJL7nZIoZgM3UwyXhGj9YKvNy+OROJgwuSaveJFvqoBTBn6eupuDEFee/c/NNBrKrkk0MYtplN7OcuU1LZUYF249Eup79+0Z/ohUm1RI8VacZr8dtV0piTM/MnYh2YgI9H2I+9zJDkW1fVvm+72hd1/IbyZBbA0US24Qw4IV8dguBYRFvyzYofJjIGeQVzEW46s/DY3EHRWhYtFQ2OhKMaah9OEJYcHvFSEEwuRKxh25QJX1V23uJgvYo69i+ex/junWb0KZU8Z0aR3bkMSGs+8IKMI5iSzzCXPBT81MMv6ZwrY8HRkaxVqNuInjPob4//EnecKBfiZdkss3e0vE3PfdlgMg3KB3OH8uE3EQLbxo5X+E/gloXJUGxVR3WFJfm0EWNt6w2jY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH4PR11MB742795.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AIB6fZBeUm+Knc7uWeTXAU0v6i4pUG0URHZz4exHk/DX6ASeka/WJC6L9xMl?=
 =?us-ascii?Q?2fsZGhEW5ereRfH6xdOIsa7uWQrqVj5CmNwSiVo5HMUgVJV//U3wbPy/jWCN?=
 =?us-ascii?Q?zuOZUXGZLux0QMK+2ORPWpqdUCU77v9iYwS9qphq7VDVnb9rBHDATEgz7ywt?=
 =?us-ascii?Q?k3erxuS/J41b+GdFYgeV6+kPErA7xO/KDf5PGvoUQz9YcKb5HUdBRVwuFW98?=
 =?us-ascii?Q?XLocO3n+0Jc7ov9WkGtdoXS4/MKjt6rny6/wpin1p+VL91ulALGkOEvO6hdw?=
 =?us-ascii?Q?sCASOflp5vypKmUpL0QaEAbR9gTgUNYekCCd0R5zPHi2Tg02hXDGKbZe6Qge?=
 =?us-ascii?Q?lCEG5WF4HgWFKRI+tiQ2ldh7/h4ANV3+BCohNhfUHrKOo1aQklXMisflpBJX?=
 =?us-ascii?Q?2hyDrop9LEjn7Xw4sp4+/3Dr4h2CQS19SN606HZsRFJvSfXBJZbxU5LKqUvv?=
 =?us-ascii?Q?XkXs0tnXNDBC7VWm+Nl2KgEcZK8rFx3QuleozoLddsmWFx8YZ4vofhCAM7VQ?=
 =?us-ascii?Q?6RSw2KIDRz5tEaNd3bJ04gQNyWXmA2fWAreFuD6k3VOAtl/FyfP6so1/wWZr?=
 =?us-ascii?Q?wE+6/WuC2joQsNYSLRaWzQ80YASm7GfIMar8pgC78Dq+RZU7kGbJe+nrayNj?=
 =?us-ascii?Q?2OZL7WjcOwhQssbTbaIajmdn64cRiBqMv3PfwmJEnjh7XglG7MF91VkvqBJn?=
 =?us-ascii?Q?T0d7n6dy685yX8bYiqrUMg8/hrMQMUW09HYlg6zbTmvlr/aExqcQwxeBe45b?=
 =?us-ascii?Q?rYftXrTGITxSsl2ZKCxbsq0v/qYrUJo8sfDaL+9+ahbdR2ZjdZ3OQ3v9dQCj?=
 =?us-ascii?Q?IExy9Pv49yWtXv6Zh0gMN2mCZ5YegI7GS77lhDSCzvLf0cWIPRJUsE9xXUx/?=
 =?us-ascii?Q?h2oZTvZq+EK90jOdyKx5Vracv08Hiygc0gLodJS34ZYu7JfSp8OQwYrNTk2c?=
 =?us-ascii?Q?bTd8YP8jQQ2IR/GW4fe3y0ZHOlsR309GJPBttHgeCDCnvW6i7aYX8bGLELqv?=
 =?us-ascii?Q?Jt2xzJkbCHmSxsr+AxRpNKpeBSP44c3RAYGDaT3/57vUQszkGb+Vk9AjilbF?=
 =?us-ascii?Q?NGeH5opns9h0vNn15xNdVWTVpO8f6jDPg1I46lk3ammp9Yx+5HmgSOT47Gcw?=
 =?us-ascii?Q?iwlT0DQaFBJXIv1jFMcxbr1G2futOZD4/X6WbjFplQ6j3dMv3DhIoUk01Cmi?=
 =?us-ascii?Q?lPCTgjoUjMag7m2XBQnHPtu9+1CEvoAoKS9ifug+rm+of/qpPY0DkSrWxb9J?=
 =?us-ascii?Q?dBNNiK2H5fGMBgDxn8ZFXo4Xn7v8jtf2Ys5S/l4GdCCTFP1or9HcbItJuiTg?=
 =?us-ascii?Q?efGnuC50K5zFyQu9xMc0yZG9BsbgmalEOMw2TQmR/thE7ppoknImY9lkLTUQ?=
 =?us-ascii?Q?XsDXsCxrctQFPgsvGfFN/tmaRxW6G/4O+WxS3m8ffVjh0IXzGMKnkwAWjXhG?=
 =?us-ascii?Q?33joU8lPwLRxJnj1hmsolX0LcZ60/mPeUgi2lfUYnpvlgJEOb6DievCfKr0T?=
 =?us-ascii?Q?1XgJlJJHKRpXOi5xpP4FCVncY6BKvV8FROdhg0MHbvHvRYCluDxsVt8VFNP3?=
 =?us-ascii?Q?3WDikTBXcQWULRdS0ApO/ddqpL0ywqn9JFyx0mOweXHQxJiFjlJCPIvuHz6F?=
 =?us-ascii?Q?SXhJyimA7SymYj5SIIzySuTmMzISXmykPYkq6FAOIgzIayfZeKgZHQ/gNT2H?=
 =?us-ascii?Q?/jPPZ1DQn1eg9nSmC/4ht/bxZi+5oYXqWc65C8isdje49uKYzBU2hvOZp/G0?=
 =?us-ascii?Q?HB183MpjumihGl61EP7S9mucMB1Im9o=3D?=
X-Exchange-RoutingPolicyChecked: Y2miAD5wMqhCelfvxQyffszJ3FDDS9TQJc5/PMK1YPPOXCWfNbeCsWytUNdhTJK/UoWNzfMHmXejsOvb/frg+IRBG5mb/OsShAv6MgAVwFrCNknnXjGTVtT6tG53bZZCRXRB3DoPi4bkiKsnmZFVINrNbPG62fIBBMaeSYCFWRkVF4Tigml/1lR24IkH3VrTBguDefafpDYmKqBdNhT7t4KFnknKWEVmiTEvY+uNUPTvlsw0q2cxpyc/BEAuugVdfBoIQbIeTm5uQRPJO0iCmWVKyJDG2lQMjW6laWxE+3pihdYhvf+FhMS17qk8O1gIgF71YqX8r1L87UFstq7+kA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4528eee1-698c-4a1f-75b3-08df55dd7d78
X-MS-Exchange-CrossTenant-AuthSource: CH4PR11MB742795.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:16:29.2049
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uJWcV2Uuvc7WwoA5eGOb9dSu5qx9OVc0qBNyXSWg9UYFwZw2sH83ezV29DRfQgxIjcntZ23S/dN1iNRi9nDxqIzaGIDjBnvEhGanpGsXPl8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7525
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 09:25:45PM +0000, Ryan Prinz wrote:
> This regroups three previously-independent patches into one series,
> per Herbert's request on the QAT thread so Sashiko (and everyone
> else) can review them together: patches 2 and 3 both depend on the
> helper patch 1 adds.
> 
> 1/3 adds a shared SP800-56A rev3 5.6.2.3.2 range check,
>     crypto_dh_pubkey_in_range(), in crypto/dh_helper.c, instead of
>     QAT and HPRE each carrying a byte-for-byte identical private
>     copy.
> 
> 2/3 is the QAT missing-DH-validation fix (previously posted alone as
>     v1-v3), now calling the shared helper from 1/3 instead of its own
>     copy of the comparison.
> 
> 3/3 is the HPRE missing-DH/ECDH-validation fix (previously posted
>     alone as v1-v4), with its DH half now calling the shared helper
>     from 1/3 the same way; the ECDH half (ecc_is_pubkey_valid_partial())
>     is unchanged.
> 
> No functional changes from the last individually-posted revision of
> any of the three patches; this is just resending as a linked series.
> 
> Ryan Prinz (3):
>   crypto: dh - add shared DH public key range check
>   crypto: qat - fix missing DH public key validation
>   crypto: hisilicon/hpre - fix missing DH/ECDH public key validation
> 
>  crypto/dh_helper.c                                  | 32 ++++++++
>  drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 124 +++++++++++++++++++
>  drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 43 +++++++
>  include/crypto/dh.h                                 | 22 ++++
>  4 files changed, 221 insertions(+)

Sashiko is not reviewing this set, possibly because patches 2 and 3 have
mismatched version numbers.

[2026-12-04] Ryan Prinz <rc4d5a@protonmail.com>: [PATCH 0/3] crypto: share and use the DH public key range check
  [2026-12-04] Ryan Prinz <rc4d5a@protonmail.com>: [PATCH 1/3] crypto: dh - add shared DH public key range check
  [2026-12-04] Ryan Prinz <rc4d5a@protonmail.com>: [PATCH v3 2/3] crypto: qat - fix missing DH public key validation
  [2026-12-04] Ryan Prinz <rc4d5a@protonmail.com>: [PATCH v4 3/3] crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

Can you resend with a consistent version for all the patches in the set?

Thanks,

-- 
Giovanni
