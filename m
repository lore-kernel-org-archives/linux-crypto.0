Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862806;
	b=2n/WJfXUg1KQ4Q7X8zEA+GqbdZw6Yjdz2kh/rFw9wWKiWOkHQQ3cW89QCrgPwJISGfRq
	 fPkZU32tSJbyn1otb+7l3cwNRTOHd7/1f+r7dqPYx1FUMYuOEWmB4qmF9bcB/xwM+lxEk
	 yMWZZzSmDjLEtczodm6pBmqOTU1AOcfG9erWLgo6oCHeJ0UaNzfPrTJPJf0kI/CxpRMaf
	 NKej46fp+GQTeKwcsj2u0bwNl1Xi2LbHf10TJhuJ+lpS6iLcGz71qhK5d/y4sM5IUlP6X
	 2V8bCgtFjyvIEpkj9m9koyDlxQ7ohvsM3jH4dXn5WXR8kxBt0DpC1q6EXNZjRwFT/Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yvP1wL8VDnQp9QRhfmZ4X34u9V7Y+atHRrA0K6weWdU=;
	b=QmbpgGA0vTyCNarKDEZdCbm4M6CgiapmGx2ss48lxG/lMTAvIt9/yscp8BRjc6yUMyJC
	 DqSFCouIQNmchhus9RYIo5wbfm8/Y8fYU+TDRRE1J8l0RX/HOlSvzoUUmFxd6xfS3Anfy
	 3OnMYZ6v+Co1gn4kBE6IEvOGZa0B5C2kSmcSmJ/f4+KslZ9Atlr3FpyYYGShUriLXjeiY
	 2exWeZqa9urevdy0vqbWGzwfuJy6ZflG6PR/5qzuvA1m3l06cf3Nka2xpttEU8bMv+1nu
	 3l6OjelNa5/4os6+sG47lmzdsM1iuA28P/pJVDbIaxNJc/Zw+mzVyzZlFybQYkPQOfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ivQLgYai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.3
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011003.outbound.protection.outlook.com [52.101.57.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9A3606A325;
	Thu, 10 Dec 2026 00:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ivQLgYai
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iUomfS2gTCsI9F9H0X4DFLJA4/UGCWwlOrgUXr7S3UepLp1wpC0EwUz5r6jKrsMSt5XX5Pj/r5zErTbNwiuuQSlUJLj2NQSW3tUYk92GrB5pXYnzX6vTiXw22mQqlQpaSbCMiFr121aVhFkW/yakYpT9KqQklGhgCWx3hn3FJlreCbGCcHNB26MYZ5WDMbFfN+jOV4Q3fRkQ3PEdTqblDirTji61ZTKsx8dlUuOoXQ1h6OKVMw7mo02jBqep2K2Jz7VVvmzew82rRDCAJFTEERpqK3l9M8P9PBR1vaQXyW6VIAkEDpY9uOVU1vDMB9MzWSW4pDlPSn4A+DIeK3/IiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yvP1wL8VDnQp9QRhfmZ4X34u9V7Y+atHRrA0K6weWdU=;
 b=GNXjZW55EAMVtl8ezX/W/hesP1KDjW/JJ/L2ErJm/35Idx2IqFW7+T7YO9zSc+4tPwr+xInpmsi3Baa8a9hLOQ16X1aHlgJEQCDvJ0OpO8doc1R4cWe1WvfzHYq+4TviWi18h5wCqIJworpF5GlWAR7X4kMH/9JUyYQYExlgfJGUidil4khf6uTk+M7R3ZiFtFe59/Vj8DZmfdD0hJR99JssIsBiWBkFvKujuE/ema6d/Nb9h64B4EWTz8nfo/ZxTsb/Mp/fLlwgsboGgcFyvpOzjy4O1LbWg5xB8gkXX90PQm3jE/yscoWhtSs0PNjzA8ecNQSiztx+tDaKdWE7Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yvP1wL8VDnQp9QRhfmZ4X34u9V7Y+atHRrA0K6weWdU=;
 b=ivQLgYaiMVjj0DQ7SRZ/RXrK7AI446kLb5w17GkS4izxNaCBzkjvyA6Ll6dgyB8WNyJLU6hK2xAGT+m2/zDlHRE44jHwqpiuLxswvuRh/30tIEnN/WN6giXGgCWIOjB3idqrzQmVF1JecgmA0aosM8NJZ6mxG3EiQRxORb1rBek=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21)
 by BY5PR12MB4321.namprd12.prod.outlook.com (2603:10b6:a03:204::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:33:21 +0000
Received: from BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad]) by BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:33:21 +0000
Message-ID: <ab09195e-9007-4cfb-a4ba-f756c73a2793@amd.com>
Date: Wed, 9 Dec 2026 18:33:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
To: Vasant Hegde <vasant.hegde@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "David S . Miller" <davem@davemloft.net>, Michael Roth
 <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>,
 linux-coco@lists.linux.dev, iommu@lists.linux.dev,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796672218.git.ashish.kalra@amd.com>
 <e9527617-deeb-4999-a911-a566e240e9ce@amd.com>
 <1cd89793-4700-4f5b-a22e-ef41e9c1c587@amd.com>
Content-Language: en-US
From: "Kalra, Ashish" <ashish.kalra@amd.com>
Autocrypt: addr=ashish.kalra@amd.com; keydata=
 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
In-Reply-To: <1cd89793-4700-4f5b-a22e-ef41e9c1c587@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN7PR04CA0211.namprd04.prod.outlook.com
 (2603:10b6:806:127::6) To BL3PR12MB9049.namprd12.prod.outlook.com
 (2603:10b6:208:3b8::21)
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
X-MS-TrafficTypeDiagnostic: BL3PR12MB9049:EE_|BY5PR12MB4321:EE_
X-MS-Office365-Filtering-Correlation-Id: c6ea831a-db66-44a4-34eb-08df56553167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|56012099006|261021135927099003|261022105027099003|261102123227099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TeP7qaFkHts9ZRJYGcZt32MPF74/ITMQ2URfARp5ejWRp+C2x+N3ePJREr5cpQ5juBRhcTmc0vOiFwA7V7AsDAhZl9gSub2YfFBGhHam0Ct41Q/lBVWR656V6WprDzcF7LnMvPEa4XZmQnj4w5B5aowCUP8efdNYEP3gaKiaCJjGjnjxK9JlAiT5yN+DoOEVjFLeeMdUtWpgCchn1DADFBijtdRND0dcLXHasJkjqCW0mAKqueRVnyHsfo6UxqrQGLZa/cQNwPclONmbQp0U+OgQRXbFr6Eb82vA/jPb2eYFvZY8kpx78XFSQpdOEjwqOIazD1ihvRNfuxz7x+mApf2uc5KYOxdpcQD4OUKCNAwNqhoMHQMLJv2IImDRwVzNa4jZUuJQej/NsMN88WCsezR8h/I5R/V08UT9zkLkJS18HvuVi2PvhiYIolpzDWy6LBbhFw86THhAVvXJrq9zXpBh2L/PvTKXorUlj9iGSFDsM796XLTcs2KS6/inIujI+oBb/+zzCBxTfnYQLXkpLqOfrBSd46ruy1RWjQZUJCuc582kbt2rNt1wAwAvYED6PD30HWOOZnEwqmcOipK+VZ0rMuWe7aC8LDHXQKaeUawdVEwteT+JIOAphhpUdM2sF7Bq+9nvTWZhT8od31D9j3tkihLqXfCeIDw1F1P74Hc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB9049.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(261021135927099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QnprSEpTRHl1dFB6NWwyaWQ5MTVVRTFBcHdTSjA4MURSMFg4T1B5cGxZc2JC?=
 =?utf-8?B?WG1CZzlZYjdueGFqTUdLTy9hM1RGTHlsalF0Qm9CeEVKeVBWTENqRHNVWjVQ?=
 =?utf-8?B?aXpHVFFtQ0dtRnJ4Y3hqVXBRVHRRZzRSazJnTHJoZVhNS3hHaERoUWRGWVgz?=
 =?utf-8?B?anloTnlsK1I0NUZTVHY2VmxNZGpVSDNNdGxYUzIzdTZuUDluYWdRODFhYXFr?=
 =?utf-8?B?SFRvMTFhM0hnSDNuZ2t5cUg1c3JSc0pKekRoeHRiV1ZxWGJkMDhFT0wwNzlD?=
 =?utf-8?B?TDhCM1VDM3plSmRCMW1kRzFUNkZ3N2g1WXFuYnVWVlZ2NkFpb2RWbzRFSUJT?=
 =?utf-8?B?RVRTbG1veW5iOFFRT3FBQ3poMTA0dlNQRy9SVFZqbFRMTmthQ3RZYXVmcnpH?=
 =?utf-8?B?VW5mQkQ4NGw1OFRkSnhVbzhmRmhqYjR6enhqSjVEL1VXRkRZSjY5M3lMOWJt?=
 =?utf-8?B?VVJZMW1ka1l4Y2RQZE5HekxteDlZblB1VWsyMGgwRDlnRG5lZWNCZGpUaWZ2?=
 =?utf-8?B?VGZzTVdNY0NQUUJqUjNTR3RkaVVVNjZjcDQ3SjZkNFB1em5ldXFJVUZ0RThk?=
 =?utf-8?B?SmtuTlRnaFhPeXNnWHFlRE9YTEhFdkd4VnNkek9GM1hsaUZmRnl1RTlCZmxj?=
 =?utf-8?B?V3haenZoNmJEL0l2ZFZhaGZXUjJuVHR5Rkh1azdHeG9RM0VjWEY4aXdxdlBx?=
 =?utf-8?B?MGpUVUkwckk1d1E0ZERFdkYxbjVrbE9sTEE5RFc2TGd5Rm9UVUl6L0FBV0hH?=
 =?utf-8?B?bEdOMjg1eEQrVFZoSEZCaWVsdVJUUkN0a0JkcUNlcnJTQkVCSWlnN05vN2U4?=
 =?utf-8?B?LzFQaDVaM0V5aDhTbXpQVFhmQkZiYWVCT1FhKzVTM3dHM1VFZkN5WjNMQi9H?=
 =?utf-8?B?Y2doM05RRC9oTEQ3eFZGY1Z1UnlHSzE5MVJlN0hScVdaZkZCUWFZd0dNd1FW?=
 =?utf-8?B?Y3drcHlDcWhmaHdaZGg1dlZpaHZZNTlwRDFYRUFkUTdEaktJWTZSbjlGeWR4?=
 =?utf-8?B?VDJQRjZETEVVWVNaY1ovY2tzbHVZRVhjL1BWaUhSOUFIMVZ6RjhSQnowZ29F?=
 =?utf-8?B?bkpaZ0VUcHpybUI3TklqbTZHcjRvc3dMeEFGM2NkaUoyWk1vdzFsYmxRYmlU?=
 =?utf-8?B?ZlVQWnVWSkNaWWJXbzZubUZNK05VT1lUd2h5cmVJRzd0VEJqd1hFS0UyNjNS?=
 =?utf-8?B?RWdZVU1iS04xMmE3QjAwT3pqNldSSkJUZ0c4Wnh3WVpFVVJFYWtIRUxYb1cx?=
 =?utf-8?B?TGhjb1lnY0IvS1g2RDJpQ0swOEY4S2hiNUJTRXFBZ0dzNjg2dUEzWHJzbnRy?=
 =?utf-8?B?dDJ4M1dhcEpvVkZXRUFRWGFwQ3hIQWx6VzkyUjFtSW9hU25TUW9lV3MrdUVr?=
 =?utf-8?B?bzV6R1BLc2lUTGxPRFNzWnlVSEpLNnR3SzZya1BPRUxFTW5nbGJoNGlzOHdM?=
 =?utf-8?B?ZVd1L1Z5a1hDOTNqZHg0RTdIVmY5SU1ML0J1SmRMTExPa245eEQxSUNWTWJy?=
 =?utf-8?B?VG1LN0lsQ3BhdUlsTVhpa2dUU3RJZFVxeEFjdlJVTXBwUTdpakIzVW1YeUNZ?=
 =?utf-8?B?Sk5iOUNzMWNKREduM0RiMXJzV3dqalZlMTBLcmo5cCszdEZyUHNZMUxnR2xF?=
 =?utf-8?B?dGd5MERjZE9KMHJSeEw4QjN6cDdkYkVTaXNiUThVMGpaUlhlRkZxbTdhNFF6?=
 =?utf-8?B?QmV0eHp3TTlSTmJ3b3VUSHRtaThHcjJ6Z0JzZ21ndUtEeW9McVc1WEI5bHB6?=
 =?utf-8?B?WkFieGMwWlZMRm5ReFBYOGlEQldyWUtvOXN0MjY2NE5IOVJiQ3M5RUFCaG5M?=
 =?utf-8?B?WXFHUE93U0ppOU1abHZBbzY5Zm5wVjN0VHZlL1ZYU0gyUlBrd3BvbmxKMnR1?=
 =?utf-8?B?Z3BWL1dqb2VFVTlpUkNvNjZhVXBtQzdlbVlrZ0t4SU1rNWpBN1NUMzI1aDAr?=
 =?utf-8?B?SHNEei9BS0tsK0FNTmRMWElxbFRRWHJnUytKMzMrRzFEdW5HUk9kVStGSVBy?=
 =?utf-8?B?V0hldU1RcWlBN1F2dktMNTUraXE3SVJ6ZnZYbVYwTG5FKzl1RSt5cFNHbUl6?=
 =?utf-8?B?WDlobmdKQk1PY210dGtmcUJVS2tuRTRZOVM1Rnk4QkVNUmxoREVHdjhkNnBJ?=
 =?utf-8?B?N2lMYjYxUExTbEdIUlpPaUJkVjRicU93VUY4RmNUODZ6T2hOMFJPdVNUWmY4?=
 =?utf-8?B?RVhBWFAyQWszUjMrNElaVHlHNzZRNU05bk93YTRSZ0tmNjF2a0w4MHF3V2p0?=
 =?utf-8?B?MFFVK0wySVZieTNPUDgyMExBL3g5bmZURG1DMllpbXJnNUMxRTJuMGx4NHl4?=
 =?utf-8?B?QThBV0d1TlQzK1Buc0lLdWlsbFBOWjBXYzJ0VlNsdjRaN0lsclljQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6ea831a-db66-44a4-34eb-08df56553167
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB9049.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:33:21.3438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wqKXUxKYmNb/D62obkgGfWJmkZxqAcipA0Vk12wD12bF2Mz6a02rSINFnvEzCkB15hBPYU5tLJ/Yf9rPmksB3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4321

Hi Vasant,

On 12/7/2026 10:49 PM, Vasant Hegde wrote:
> On 12/8/2026 3:56 AM, Tom Lendacky wrote:
>> On 12/7/26 13:52, Ashish Kalra wrote:
>>> From: Ashish Kalra <ashish.kalra@amd.com>
>>>
>>> On systems whose IOMMUs support PPR but not guest translation, SNP
>>> shutdown (e.g. on ccp module unload) intermittently fails in the IOMMU
>>> step:
>>>
>>>   AMD-Vi: IOMMU PFN 11b800 not assigned in RMP table
>>>   ccp 0000:01:00.5: SNP IOMMU shutdown failed
>>>
>>> The PPR log is allocated on these systems but never programmed into the
>>> IOMMU, so the SNP firmware never takes ownership of it, and reclaiming it
>>> fails whenever it happens to start on a 2MB boundary. The failure also
>>> leaves the ccp driver with SNP marked as initialized and the SNP panic
>>> notifier still registered.
>>>
>>> Patch 1 only reclaims the IOMMU logs the firmware owns. Patch 2 removes
>>> the RMP lookup and PSMASH, which are not needed. Patch 3 completes the
>>> SNP shutdown cleanup in ccp even if the IOMMU step fails.
>>>
>>> Tested on Bergamo with repeated ccp/kvm_amd unload/reload cycles across
>>> multiple boots, where the unpatched kernel failed intermittently.
>>>
>>> Ashish Kalra (3):
>>>   iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
>>>   iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
>>>   crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails
>> For the series:
>>
>> Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
> Thanks!  Should patch 3/3 go in through the IOMMU tree, or would you prefer to
> merge it via the crypto/cc tree?
> 

Herbert, since 3/3 is independent of 1-2, would you be OK picking it up through the crypto tree, with 1-2 going through the IOMMU tree? Alternatively, if you'd prefer to keep the series together, an Acked-by on 3/3 would let it go via the IOMMU tree.

Thanks,
Ashish
