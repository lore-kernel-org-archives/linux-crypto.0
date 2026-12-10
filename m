Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878038;
	b=DfTRD5gYOEuhrbZ+6FRqIT3mEFYi+6QzLJu3JhdDt2SwdsjE/46Hix32yiTkKSUDcg8b
	 AK63cdiCiAQWKPPq1j5+L3mQLc1XS256Q9L9/wxHhHrJmThvFiWb3ELLDKsVkoCguOTjv
	 krucE0c090AloRnBY8GZsNQ9/bSifiv+fBxbPTb/REjwVYbSbIUPOSzyl2zTCDb3Qgwjz
	 ZqEsD0pHyySsIoTG6/iPcYKncg61MfJSTx7XlpJqnePO/Aacan/w92gzQZ8XBtMPKioLH
	 ghVKUtTP8Q2AO6YXcY6QWyNn5290o0P9dmz23elAqLE5c6rZ4XLM2RwZiGHfe+BVF1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=g6nHraSLXokfWg/4k8ii1Qk7VXVq31h3UHhlwhzsyII=;
	b=q1Dosw6CTbC/uDFopoY3KcVWmm+cVkRMrz7m+VZF9vsfNUhUlfbb6Lkjj1Fhkm5yL/mU
	 BmN21dfzenTormkxBwQvfbqBkEObzuWofkTK8x5hZ5FXeGVfNSgvCq8VYbvOeh/tSd91Z
	 C0Y4Te82gW0BG9pdlhFmN2x9lXqxI1BB8VmjrgEKly+N8v3QQiq065dGBG6V4+vXdXHCd
	 d83veLEi0Et4Uw11839XDWIf8PBTUa+Rn1oZS0RBvZzFE3ARU7VmzzjWjsWCqZgdqs4y/
	 wNO61eVdxi4mUeIIW2sdKjiXhUVm9JXeSS1FN+zuRtY374Cz6fzkv68+oFCVESMfcUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ot2W9tmX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2235E606A682;
	Thu, 10 Dec 2026 04:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2235E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ot2W9tmX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m5WLBTFIbZOI3jcqOwaJGzoQO3Wsy+jj/x5STxifiYirNGJZGwE1mgzH3VvPHjDr1FsVM2Wu2SKlbN6Gpl3e6mRSPCPIYHAo7efzcCzzpOZ0HJ2qe7NIL18CbL188VV/XrLLl8DnzJbU1Ow5poWxs6BLQ3JtKopMnFm48J3l87kyqbbi/AfuQ/HLShx9v4ML0Of4RWJc7BuIhX24H2XMtNawB2UFRHtH3CA3rGHAMPw+mVpKVowNahuW55f5HZPxAni+t3RusKVLC19J4h+89QdUw7W3OXjaQaZT95ikNsqxd2Iatos3n1PBz4DvdERWrGr/H2pYxpX0LjAVcdvGYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6nHraSLXokfWg/4k8ii1Qk7VXVq31h3UHhlwhzsyII=;
 b=puiblPymgiVOZLGPIlC48mg7lLPlD/SkM1IbttlXVqhEk1uWARO0hcASwrfms/CV+nJBIb2wTGo3/mmY+gLlE594DIBNnV3nt2109EJo2cB8TOiXE/5KwbjFgkd9rpCWXWDdZt4moiRFqy+RINaEiNv/W/LVnjG1F+Fp8Ufgv2piqFuUMKy5dB664FCgZoO/j55gNzNaHrQn+3z8KHUS4bQJDT+afiCkL0qA2du/r7Mww/sMBDVpdetlrTGq5jhVYKefEPiQ0mxgFxjnxP6yO2TRI38fxsd0rgizc1bbTh1EV2tLEmDREySn3EFvaU0Ej/HVevSvymOlXB02rauoug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g6nHraSLXokfWg/4k8ii1Qk7VXVq31h3UHhlwhzsyII=;
 b=ot2W9tmXliB5EwkI/yV1PUdYEnscuYbJ1uuU9/XtZnPpU60C3l9/EkVSM0fLr7oEQmKSDjP50iotCggspCj7NECAjJ/JVAUzdMShJ7z2Ny7aPYExN/y9RRQe6OjfjBhLHQXfQFrs/be2VOhJDyfrolAkF51WymWgJ0ztxOS95Apnosubcuqa2oRXblc7OKB3gKOXxvZ80iZkBQ2uuoHC7YfFDBh2sc1FhMhJAtsFgskBhiYBeV3Khz02fTXduKD4HsosnuNAithM7RyfB3DzoONoWL05ELDXowUGqzU5Dhg3BpEzvatCTYFLqCqDR7BTom50UGxb1xBALPQuCsv+/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by SJ0PR03MB5870.namprd03.prod.outlook.com (2603:10b6:a03:2de::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 04:47:14 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:47:14 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org,
	Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v3 1/2] firmware: stratix10-svc: add FCS random-number command for Agilex 5
Date: Wed,  9 Dec 2026 20:47:10 -0800
Message-Id: <20261210044711.21178-2-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261210044711.21178-1-hang.suan.wang@altera.com>
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0087.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::32) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|SJ0PR03MB5870:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d2a6586-810a-4249-6a94-08df5678a936
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|22082099003|18002099003|3023799007|921020|261022105027099003|55112099003|261028144727099003|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	mWEfD8WRAe1cfkl8p9amFAXEg5+CxKAAT+tvMI6YuTyPqhb2wSP1YzhodR9nnb7f7wpGvNncCYI1yeUel18mPFm7sWHC/7hOt/B71imjVKISdEALvfwWgOadxEwcMF50AtHiXF+7v6EshEImEXQQE3TZT4BtFCpTBtkO7sjT5awvlT3PDme3vJJ7mBjOI+oclZmfOuAp16YJ90Ov77QG+/wzfO8eutkGHYvvPAGsGZCFnMmE0gO5DjNK2WbudijKsANyqflVE5EcWhI5PvWdeTiG15DIQg2OJIWxzpffRujVlc87d9kWPg0iVU8tr8pZ5JRFcMXBEqS36AcQE1u8z1FryqsVo7gfEujSvlCaGYIy9ayzeFJp7oPJbKG+Z6BG7BLQI52cyGDCuVD8FfjSJIxVtJzceKqmH0gCdA1HnobursbJJ1AtP2KhvoOyGqxvFi0iZJylCAJxlSuPoVYi/niU+2KRehwojKhMRfFnpMhGchjSNhOlNbMbZTA+7+tJPJ9mhyDeg0lCGhdXcNryDIUP7iSexqfNi+PLMb9OWNn0sy1UvwytIuwvlkVDEFXaoKKTVFN1fY8eV7fFVDjOesCoSz6687YoOEcBYWmYUljdXl2aYpek8PCraoy69Mjz58fzsXzo/uhLgB6g3sRAhPr8X7lq+F9CKFoNoIu5S3amFdHtylmuSqfBVc9MDih20yHhQw5S5yPg3m+sDSHYmA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(921020)(261022105027099003)(55112099003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RKKv28Y9nStC8+OKofLML08o5MuvlzLPPKaqWYIdY2s9HaZkfA8oF5ZrXJkB?=
 =?us-ascii?Q?VzkI/9uKIUpq5MB+tFAfpRIJq8kcf4i+GIinau89/F7FKSBepCEjDMAdo4vI?=
 =?us-ascii?Q?J3nfD/+j5Vmxzer9pjl9rMZ4wZJM9VVQoKKRQTsVXs4LaDdsyMMoJ4H9MLTK?=
 =?us-ascii?Q?puUUezhj0SVntvaCaDDcX+3rBoqCC9R0q0P3Fsq4ui/bF5Hc97bp03MiL9BZ?=
 =?us-ascii?Q?a8NtxCRL5k1v0sma9tUkQtcGLX4jRTxtdvDqBH/sihqbf9vJWn2QRalx1Rnm?=
 =?us-ascii?Q?HrPZzdRrvyosEkeatQn7k/+po2AdEgT7viCWfvvpor5H9jE/9LXiy+WFYQdk?=
 =?us-ascii?Q?SHxnx/9laeU/PDmcOzO7Hme8iwkqxlX6nV00/TONtpByN9M8k8d2u/PD31eK?=
 =?us-ascii?Q?ZXzNxfakvJ0l685CBqA5CYSATdiLzpU8PPd/KVmRW9jkwQI4hZ5BBOm+25LM?=
 =?us-ascii?Q?Ckt98cCtsvEcYMgLTVJRTp9aVu402hxZ2TVz+BAeXCfr7+qk5v7Q8V4AzNGJ?=
 =?us-ascii?Q?kvJtOQWI9dfRr/oFfabLcF4uNcdaTsmy0PKxeDLOTcFDmDwBEr6u4T8Dg574?=
 =?us-ascii?Q?d9R5Xqb3nJLpmsMGE/66dDcv2BoYid2LqkRH3FXoILL6Zm4UM2Liw02Gm3/n?=
 =?us-ascii?Q?EMfdrvaKrONFQBGtwUbjyUqMMWHB9+DF5Jl7LsjloKbUjPe0rkfk+jEp1o+W?=
 =?us-ascii?Q?sMUDUdZk1osnKgIu9nyP2bArS98asphkjsViGSThI+2ZtJ48L6BayT3y1i71?=
 =?us-ascii?Q?QF6aeGd69YuAKEUCiwhIy+EymFAS5l3Hxy5gjGl/HwGCcycFbI7xU7HtT3wa?=
 =?us-ascii?Q?asPoc6e8GtBhpFjNGIIYsM6rYHDSYyUIMPTtUcirywxB2ygsDmWC9OUtiPxS?=
 =?us-ascii?Q?6Q2LtUF9Xcco715/ZOMoHvB8id2kcyu/MftPCEKvEHwES6IZ5210mcJq60vU?=
 =?us-ascii?Q?anHYd6apl28m4RPnLYf9Nz4jMmmF6JiDggt37qznDPvk05iup5hSPGZFfLxd?=
 =?us-ascii?Q?1IHduMCYSw+sEL4opixtSHRdqtIM1US2fsGPKWHOL90ReWDEpHjfU7DC4Pm0?=
 =?us-ascii?Q?yjqqiBVKupbgtQhGw8rtHO85mcpEYZ5PVyJ+UaU+djdK4oPiYoa7hM/5mtOl?=
 =?us-ascii?Q?uQtPQn7C410MmKgXIbbHrBNJ6//uQYJi0CPoPowQCXaAWCc1sCaUaiyNfW6j?=
 =?us-ascii?Q?63FpxMrCtTfQZlO8ikPnizhmSnfNYUjnvuvHKDnCPnRVHUbe1VDmQF77CuBZ?=
 =?us-ascii?Q?49g0BaUxWLUWbaOpRxsoOioYufPomTv3riYrZAb9hwihNNEIEonCRUZWCnHs?=
 =?us-ascii?Q?tRpsQ7CGSbRXQTvbWA1XlEdwLioapMlosHRKU2/CJEB8Lj6UviqNzC+ngbkI?=
 =?us-ascii?Q?j5ieXaA3FbR9W1XmPi/tq7aCCHhmwCK7KNy22O+0W/AXBhQlcMEAtOiwJvMi?=
 =?us-ascii?Q?dXawnniQpMK+wNEnqTk1fgtQMaU9MK9k7pr2Ux8Li3QH7VrA8aj97AtvLBBd?=
 =?us-ascii?Q?ixyJsGF+CAAbPPaiSnvm1/T32dfpnZmSGX8Pa6IF9q42XaRtapnIDULSX3UY?=
 =?us-ascii?Q?eXYfPuW33UgKOXoAcxC1chDlM5chEFfpVhM2AUkFjLc/sUwhMhtjp9DdJoKw?=
 =?us-ascii?Q?GrfWttnXhUa8evlrsrgwflVjEz9y5qmJgfchckxELq6m/dGVpMSPQHu6FGJe?=
 =?us-ascii?Q?eFiZi06yN1ZtIQCRi7Gbaa2pJP2bQDVHsGxCyp2T0TF2UUjcH0oaF2oi0GB0?=
 =?us-ascii?Q?acTjFuHAnQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d2a6586-810a-4249-6a94-08df5678a936
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:47:14.5620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 34AlmJrqM5ESglLqFvRJMCIZ/2QVSISgEvHGaGYqUNP3vqOFFf533nfmASLYxwRuQkWdXho8KMepAWD9dzgCAVwxQ9ZWF+8OKyWBXJjXOpI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB5870

From: Hang Suan Wang <hang.suan.wang@altera.com>

The Agilex 5 Secure Device Manager (SDM 1.5) exposes an FPGA Crypto
Service (FCS) random-number primitive over the existing SIP SMC
mailbox: a session-based interface, alongside SDOS encrypt/decrypt.
The service layer has no command to drive it yet.

Configure stratix10-svc about this interface so an in-kernel FCS client
can use it:

  - add the asynchronous client command code
    COMMAND_FCS_RANDOM_NUMBER_GEN_EXT

  - add the matching SIP SMC function IDs
    INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT and
    INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT, with their register-usage
    documentation

The transport is unchanged: Agilex 5 reuses the SIP SMC calling
convention and async mailbox ABI the driver already implements, so no
new transport mechanism is required.

COMMAND_FCS_RANDOM_NUMBER_GEN_EXT is dispatched as
INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT. The session ID and context
ID are taken from the client message. The destination buffer is the
physical address of the service-layer payload, and the payload length is
the number of random bytes requested (4080 bytes at most). On completion
the value returned in a2 is passed back to the client, as for the other
asynchronous FCS commands.

This is a prerequisite for the SoCFPGA FCS hw_random driver, the in-tree
consumer of this command.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 drivers/firmware/stratix10-svc.c              |  8 ++++
 include/linux/firmware/intel/stratix10-smc.h  | 46 +++++++++++++++++++
 .../firmware/intel/stratix10-svc-client.h     |  4 ++
 3 files changed, 58 insertions(+)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 386673bc093f..d6d1cf19d5a5 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -1643,6 +1643,13 @@ int stratix10_svc_async_send(struct stratix10_svc_chan *chan, void *msg,
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
 		args.a2 = p_msg->arg[0];
 		break;
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
+		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
+		args.a2 = p_msg->arg[0];
+		args.a3 = p_msg->arg[1];
+		args.a4 = svc_va_to_pa(ctrl, p_msg->payload);
+		args.a5 = p_msg->payload_length;
+		break;
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
 		args.a2 = p_msg->arg[0];
@@ -1757,6 +1764,7 @@ static int stratix10_svc_async_prepare_response(struct stratix10_svc_chan *chan,
 	case COMMAND_RSU_NOTIFY:
 		break;
 	case COMMAND_FCS_CRYPTO_OPEN_SESSION:
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		data->kaddr1 = (void *)&handle->res.a2;
 		break;
diff --git a/include/linux/firmware/intel/stratix10-smc.h b/include/linux/firmware/intel/stratix10-smc.h
index fb01116c1cb9..601f14bc8e29 100644
--- a/include/linux/firmware/intel/stratix10-smc.h
+++ b/include/linux/firmware/intel/stratix10-smc.h
@@ -669,6 +669,52 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPGA_CONFIG_COMPLETED_WRITE)
 #define INTEL_SIP_SMC_FCS_GET_PROVISION_DATA \
 	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_GET_PROVISION_DATA)
 
+/**
+ * Request INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
+ *
+ * Call used to query the random number generated by the firmware.
+ * The maximum random number is 4080 bytes.
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
+ * a1 session ID
+ * a2 context ID
+ * a3 size of the requested random data
+ * a4-a7 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK, INTEL_SIP_SMC_STATUS_NOT_SUPPORTED or
+ *    INTEL_SIP_SMC_STATUS_ERROR
+ * a1-a3 not used
+ */
+#define INTEL_SIP_SMC_FUNCID_FCS_RANDOM_NUMBER_EXT 143
+#define INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT \
+	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_RANDOM_NUMBER_EXT)
+
+/**
+ * Request INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ *
+ * Async call used to query the random number generated by the firmware.
+ * The maximum random number is 4080 bytes.
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ * a1 transaction job id
+ * a2 session ID
+ * a3 context ID
+ * a4 buffer pointer for random data
+ * a5 size of the requested random data
+ * a6-a17 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK ,INTEL_SIP_SMC_STATUS_REJECTED
+ * or INTEL_SIP_SMC_STATUS_BUSY
+ * a1-a17 not used
+ */
+#define INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT (0x12D)
+#define INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT \
+	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT)
+
 /**
  * Request INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT
  * Async call to perform encryption/decryption
diff --git a/include/linux/firmware/intel/stratix10-svc-client.h b/include/linux/firmware/intel/stratix10-svc-client.h
index edd7953d5d08..8dacd1fb239b 100644
--- a/include/linux/firmware/intel/stratix10-svc-client.h
+++ b/include/linux/firmware/intel/stratix10-svc-client.h
@@ -128,6 +128,9 @@ struct stratix10_svc_chan;
  * @COMMAND_FCS_CRYPTO_CLOSE_SESSION: close the crypto service session(s),
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
+ * @COMMAND_FCS_RANDOM_NUMBER_GEN_EXT: extend random number generation,
+ * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
+ *
  * @COMMAND_FCS_SDOS_DATA_EXT: extend SDOS data encryption & decryption,
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
@@ -202,6 +205,7 @@ enum stratix10_svc_command_code {
 	/* for crypto service */
 	COMMAND_FCS_CRYPTO_OPEN_SESSION = 50,
 	COMMAND_FCS_CRYPTO_CLOSE_SESSION,
+	COMMAND_FCS_RANDOM_NUMBER_GEN_EXT = 81,
 	/* for extended SDOS encrypt/decrypt */
 	COMMAND_FCS_SDOS_DATA_EXT = 82,
 	/* for generic mailbox send command */
-- 
2.32.0

