Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504978;
	b=VEXu5WiUjd64uy8+obCEND29yZdAwRtJgfCbL9PWFyZrAp7vMIkROL8I6s7InxqLzzSR
	 uUee2vOVo4763Di49FWhZC3TvUo08/8DxUNxsjiC4/FpbElRaD8bBmNqptonpUPzyJ4gd
	 FYaLzbk7B5JCExlKEveraZ54WTQJC8+ViV1+XspWjSbrsefhxIGLJj0Sdo90QGhneA232
	 mnaSa4aqK30DbQRP8BV7bkXYPG9OVbHaoKnlaRk15OTguLWDJfm6TYPG3pc6EU/M6QaZZ
	 gH7SwKKHWQs9n0X08pkKP1oAnbaa8jg2VlYf6srB+j8KU7STI769jOGVOsddoYOAVbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504978;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qNZCyJWtSoHCaFt+dyIatuRUA9JrYQBfEWmrOAT5DRs=;
	b=1xDVPtQUzqAfk4+HkVRY59hkVhKuSaJuqMB4hsFpA2ZKzTFyNS8FE3ce3kCII5mwFEP7
	 oWefufS1qvFiIH6UtI6ZBcRgLLSspeFoxxoRWYduyQGyOEgdo+ZvQlpGFPkVwMUsQeD6K
	 ZWTnVVPkBqsLouNqkcXk4cv7K2hQMiwzsNZX/CT8whxOW4mRBLv2oAkpaLyidCE3Q+Qgt
	 qLtz4Vo14VoQfrCCpJmQyo4yLmBYuQ+uS1LqIUxlorKXVgW4fZdw9gS8hdINe3H+keUDK
	 1+kOlpMbj43II1hTQ4EhnYhwXyWQNp5WxAfTUp1sswSsb4UmLaMvqebLjAOnT1/pQmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYwO2MiN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013032.outbound.protection.outlook.com [40.107.159.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC80606A31D;
	Thu, 17 Dec 2026 10:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYwO2MiN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=auLjkXisQSXi79vLu2l9rquSBoXWhjbwQGuXrUv5ugJvMIHq8lhZijhGwQV2vBUOY8ZbDsm+J+bWkLmlX3DIhw3c1rLG23X53x8whqGwRrjXDwAqsOuLwr8iFnES7GmLJnSfxOB8jugi12395nbe5hxxi/fjJMn/QFfVe+eHqT6SDzpgjrllsG5W3cLa3/CrcGkjWpaQwqNSwqq8jUANEENFH2Xdqcm90Jls1e5zrOJe89gdoYavq7fywOSnGUwJZRjFrMQhkL4o/7PSeKdgPAhvovAnS5J8DFjS51Lg2C1B23mJNRYVYCves5tX37eLXqXe9jGG5mkV5/zFeJ/8vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qNZCyJWtSoHCaFt+dyIatuRUA9JrYQBfEWmrOAT5DRs=;
 b=WBYeiB2Ob8k54mKtN2RGP1WeVt9dDM/kx+dG7YcH0Z3SlDvYmuZ+3DcLzP4D9qT2Lmhrd6SwNVwzrlZlfs98onE7sa983eJNUm5Rz8NlphyWQ3BZ2XRZzRhC+ZCYsYX7uOiCAOl90Pkw7Gj3/7fC1SL5ZfSNoBRHDUyGOjmE7UOFF/ZW3YausuNWzAU9H8DFpQ9UMgeL2oHrcMLr2uB/ucxv4BOnCdq+AgmWSeFbIxzGw3shSQlCpct26seSXulwP5e++AoD6m3Bvvldr1evZ6JLOl+TVMyOsfZA5HJNXQh/vAafXAOifFTa5ZAH7Q6sHMdoAaNehGvOoOlmpdVvbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qNZCyJWtSoHCaFt+dyIatuRUA9JrYQBfEWmrOAT5DRs=;
 b=EYwO2MiNBS9IcRElz1tITVaq3NRTAA6BM6dMm6tnH/P1awBB6RypQgGYrML+HjCRqbWzEfqy5HGUuqOQL4dsgdVNlNC522tpQKSunLteLmPc46MiLtuowZR1F/54sz07bU0Q7RFQOugay5MFukIt0kbaRnK2qNxE8I52P6EUECuiQBumKOR7iw6oXlkBqwQiEPIANs1vrjc+YGf2wffiRLl2TzVWIWRh2Nx6km9mxjh/s0NJIn8/x+ZFIkM/ozT7HzCvRm+uu0RHtYXBO9acrcsRNFD6VvC48f8wc/FKXCv9nO62cilWGtVRiGYBOK/0D7rIbqbPVp9OUd3UbEIYaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by AS8PR04MB8865.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 10:56:14 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:56:14 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Cc: linux-crypto@vger.kernel.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	changwei.zou@canonical.com,
	meenakshi.aggarwal@nxp.com,
	tudor-dan.ambarus@nxp.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] crypto: caam - fix in-place RSA DMA mapping
Date: Thu, 17 Dec 2026 11:56:12 +0100
Message-ID: <20261217105612.2428459-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com>
References: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::13) To AS1PR04MB9358.eurprd04.prod.outlook.com
 (2603:10a6:20b:4dc::19)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR04MB9358:EE_|AS8PR04MB8865:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1bb163f-e7a0-4f26-8e18-91ca9cc6730a
request-id: 764136ad-53e1-4341-6e80-08df5c2c5e28
X-MS-Office365-Filtering-Correlation-Id: 764136ad-53e1-4341-6e80-08df5c2c5e28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|19092799006|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	fPrc4jfn/Iz1TOXas6E6XWoysXffgP6X2caMMo9rDN2mfEOy4WP5/0Y81jWxEYvvf46mMVpZWZpjuv0RQru5R1KqfSAHAzSvL1EMOdpqgjYRnr0s5hHCyOHIHmE39/zvsmCxe1DOFRBCY0rkCk5AMtMTY0vMR3MlFyFmiKJfxSwOAWFueaRO27e1RrjynhYXCQ3NFHxsTHAJYRmpXEUXcKCQgpSd7/nhfdN6R9VUwgq97ho4KEpuF6jJuPcIiTPEFLWxrBh0ulXCed6+oZoNcsU+W/k3K9huc6hpgYqkKpYj15Rmf0fuDZSMTS9zTDZRsI80DNb1qxAmUhddsbnOnIKOCa7pVnyV+O1c7bNGmMwNt+9kz3yZk4MBVBwwKv+2X2k7SknhW1Gpw5itjnYUazX1L+ZRR3iDfZpkArZBRTpqA/wPmcGTO3yuRhZUoqyfaQtIZiHSC+p0zgelUQwapgMAQ8kQZ+3YrFc8bb1RvDyWD9d5xV3mLETqfpzv20KLsPZIAig+3ngvRYek4kvI/gXo7KixBcUoDXd5IkdnbFvTXZv/6huODw7maItCNRUqjn7oXgcSL3+wuKhRJ5zXJpCoDVnOKKmR3PiuzFts3oj4Gyr6rzUXFTzbjwNOOv/h44XpZcbTaiBlqsntDtGrZ5alYpMkt/JxmmcA/dvzgV8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emVad1FtOTgwUUp1NVloWW9FdVBHRjUvNjdEcXA4UElIUTJXUTRKSi9TeW9k?=
 =?utf-8?B?ZktoMVNpU0tCR0tkSXZPYnZaUGVhVGVnN0FYV3N6SXk5REZyaVYyMGJHNmk3?=
 =?utf-8?B?LzhmZTV5VzNRaFpNM3pGb2JueldKZmVsMm5COEZuRVUrQU0yeGpvZjIySm8y?=
 =?utf-8?B?MXVQZVdENTczNlltK3Q0ZEJRR3F3a2lHbE9WOU9RTGJlUDVaY0J2Ymh6Nm9G?=
 =?utf-8?B?QnlnTlVXbGVJblV3ZTBSWnpBL3phcXZPM3FxZXl2bnpscHFyREoyMldnSzFX?=
 =?utf-8?B?MkZPSGxDbW1UWTdleUhxYWxQb1NjOUk0MVFNaTB4dWdKdXZwZzk0R0NZeEcx?=
 =?utf-8?B?OFFTcEZyUzNCc1c3dlVtNVhGWVN1eWxOUDBSNG8ranlQS1RQekhjdHRaZjNi?=
 =?utf-8?B?SFQvbUhoUVlteFEwMmtiaDJTcVRZWnlIc2xxVFhEQ3VXYWhMeXlnOGFFOTBO?=
 =?utf-8?B?WFVrTXR4cHYwajVWeUpNRmhUMHVmclR4L0Z1VUEyQkQ3d2dhN3ZrWVZaSXRs?=
 =?utf-8?B?WEJIeXZiZThMbm5NUmtNTFNmbE5zOGJJUVFiS00vc0ZqdG5JWnZtUjc2VVdG?=
 =?utf-8?B?K2tPMUtrQ0VITmlGSUwrNEFhTUZLSE8zQlZxU2ZaTjBQZHNkOEN4TUVQSFI3?=
 =?utf-8?B?VEJhY0E1alJ2c1VIN2FFQmxLbzRGQjBFTUJJcDdqNnFGMUkrbnBtY0lNSU5L?=
 =?utf-8?B?Q3lOYzVSOU1DL0ZUOGJxN3NZbGhwRWFtelR6M0htdjQraDZoMDVZZkRka3k2?=
 =?utf-8?B?VjJZWEZUdGlOVTc3ejRXSUR2elg4TjJBdUw1KzNQM0Q3L2liNGZFa1hXNDV5?=
 =?utf-8?B?Z2UrMXVwdmF5R1I4TXRMeWlvMTdpdVZWaWRCWURRYzk1a25jN0JBVm1GcnZC?=
 =?utf-8?B?dkhOZWdUaXdUOXNVakMyZ1BIM05PUXh4b2h0QXZJYlJlRWVxbXRDaHFZSGhu?=
 =?utf-8?B?REV0SDcySE9RZGtHcENQZ3dmOHNiZkx3UHhnbElTcW95YWhVWWkzSXhwdS92?=
 =?utf-8?B?N1pRNjFwMlZZNG44ZUNWSCtWc1ZoeEVEMEFVbndzVXh5ZjhtTHoxNDdOK3VG?=
 =?utf-8?B?WGZvdDdkUlYxZ3RtODBpc016akw0dkUyRklDWnRBdmRhZXVFN01ubW1reEVn?=
 =?utf-8?B?c2xpZVlpZXRidTJVdFJaVUpZU0hWVXAxcEV3UUtXN3N0M1h4amZGKzRZenEv?=
 =?utf-8?B?VzlhTUx6dDNVRCtSMFVIUElRdDU1bEJVeXV1WGtwRWZFWlZ0d1ZxV0orQmlq?=
 =?utf-8?B?N1h1c3lJeFFNamJsa29tVlpkLzRsNGVMQmVyUzMwS0g1YXFSY0tKejZSZyt0?=
 =?utf-8?B?dVFmbnQ3QW1ac040RjUzVjlMV0tLQUZEQ3NaWE9rZ2M0NDlkdHdiMFhVOHQy?=
 =?utf-8?B?eXdlR0FoUGJYbnVKTFhOMkM2UVgwNEN5MGRQV0UvYTBJeldpcForNzFudy9M?=
 =?utf-8?B?M0s2VWlMcGVTbVQ5eHJ1THUzbG9aY3JGVzJFc2Vqck5XMTIxZllZOUlsS0pV?=
 =?utf-8?B?ZWtsMkVMN2xvOE1xZFF0NjlubXhKL0FGQ1AzdWkxc1h5TUNkQlZCczllRDlo?=
 =?utf-8?B?WWlicUI0WDhsN2h1aU41Tis1M2lWMWZuR2tlSEFLb1Y0SEVqSlROU05LSmhR?=
 =?utf-8?B?cmpmL25WNzBmTW9JY0MrdUVCcVQvWmd4bTFWY0Fyek9nOExXTlltbGtmZVdP?=
 =?utf-8?B?dHNYeVplU1oxM2tqdExKaWJHdXNpUzZ1SHJBckRaU3dWSHcvQlFrd0g4RjZl?=
 =?utf-8?B?SVBTV29lYkFWNGhseTBFSGd0K0JBVmF0SkNkMVdBTTl0d1dlbTRHb09QN3M4?=
 =?utf-8?B?Z08rM2Y0OS9KRnpUaWlvazdSYUZOazdJVFp3Wi82OWRZVkZNNFFEaWwxaFdi?=
 =?utf-8?B?NUQyVlNGOHY2NERnb0pIcWxLQjBSY0doNXVTbWU2c2NrYUxNVHkzdjhBMFNL?=
 =?utf-8?B?ZXJldGZ2SXpBNktOMG5WanIzSkVUOVV1Y1h0U1Uxb1BGbVF2V1lEeXNFTTlF?=
 =?utf-8?B?cFRhVFUyaWRoaFdjakk2c0Z3c0daWHhveE1ZZWdIZlI4OHJjUGZGa1ZSOWpZ?=
 =?utf-8?B?REYvaGwwb1V1RkFRZHN0em9LSDNqdDFYT2h6WUdsK2w1MTBNSmRnU1NWOFFv?=
 =?utf-8?B?aWNndnJUZWRGdGN4TjBxc25oenIxQzhLWGFSblZhbEZ2MUNPVThYS1lpb09Z?=
 =?utf-8?B?OFo1MnpzelBpVE9Nck9WVzNkQnprTnp1czJsdml6aDRTZmxNUHdVdlJndGl1?=
 =?utf-8?B?ZS9sYWRKVHA5SVZweE0rTzZOdnZOaER3ODBraHZldVI5WTRIbnRaWW4rckY3?=
 =?utf-8?B?MUVtV1Q5RlNjRVByWllHL1hpaVJBdnhPYTVvU2Ftekt6bU96SWQ4eXlQa1Jx?=
 =?utf-8?Q?B7YKQYbIqWj9BuLyiQuD1qWj4CzcZ61/j5lUedI4xjw9p?=
X-MS-Exchange-AntiSpam-MessageData-1: 5CgwvvG5hkaU0A==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 764136ad-53e1-4341-6e80-08df5c2c5e28
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:56:14.0968
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g2siIFBs/FT6vvHKeGceupl0O0UzPacRQt3u1ppOkJ63oyWDVReSuqR/IJihg2AxR3ddjB5SJGngAQYVFxBQwGw5sAfEuAAnkWJ/6614aTP++kuSoG69GqiyeHwyA1Of
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8865

Hi Jeff,

Patch 1/2 looks good to me.

For patch 2/2, I would like to test it on our side and have some
questions about the testing you did.

On Thu, Nov 19, 2026 at 02:59:46PM -0500, Jeff Barnes wrote:
> All 12 RSA-2048 public-operation alias tests passed. These covered
> single-entry shared mapping, two- and three-entry bounce fallback,
> leading-zero stripping within and across entries, and unaligned
> buffers, each with direct and backlog-enabled submission.

We are setting up testing of patch 2/2 on our side: i.MX8M
(dma-direct) and Layerscape (CAAM behind SMMU), with
CONFIG_DMA_API_DEBUG. We would like to start from the same cases you
ran, then extend them to private-key operations and the other key
sizes. Could you share some details on the 12 tests?

1. Is the test code available (a kernel module, a tcrypt/testmgr
   change, or a branch)? If it can be posted or shared, we would
   run exactly the same cases.

2. If not, could you describe the scatterlist layout of each case?
   In particular:
   - the entry sizes and offsets for the two- and three-entry cases;
   - for leading-zero stripping, src_len vs. the modulus size, and
     where the zeros sit relative to the entry boundary;
   - for the unaligned case, the offset used, and whether it was
     applied to every entry or only to the first one.

3. How was the result checked: against a known-answer vector, or
   by comparing with rsa-generic?

Thanks,
Sahil Malhotra
