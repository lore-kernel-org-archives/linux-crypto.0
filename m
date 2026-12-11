Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985597;
	b=IURxJ4Bm7DmaAAMpnfiyLubuKPCEC6hApOv7oMKDnC3XBHzB/F8Oj9cGF6L6l9i871No
	 D0e585Er1b7NLpfLIkL+Bljo4ypro8qA0n+NQIzSVxRXQwFB+Ew4Gf78xzYnUZp6DigXJ
	 KgbJnK8mQHMS7lSLtiyIv28VIgOwXI43Gke/3Fua/wZnsXJR0we+HujUE/Ia9BzZBd1VD
	 g/kfjhbubkAKiwQEngyFJ7i2JpwJxDi203ZFskrLk+QF2ij8doV/ic8570WPuzGC7Lo0H
	 18j+5GW6DjMAgnVFiwBVpS8TJRdIRvxXAPzuVP3bnt95ip5v6yB4O6NLOQGkheCDeAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985597;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=l5go8DXVwaM1jNHVyOgx0ZZeqIMycHUou7/aQtzeH2A=;
	b=q4XAlnfb8vYn4S1tj4tyh/jINzzlP2PJMbzdUIcvMvWxFd8zjumzsJ5H+mGi9PZalIv1
	 lL93qp6xgJQMpt/15IYgzoTEjXZAh2cYoU38SVxxO+E04c5tZq8/14aYsVFPrx0X1spzb
	 kq+LXpxMTeUm01NdrrGsYzBWIiSZCIvtsUkQInwXpg3PjofpwjkzNJTKjn3Zgix7VjpMm
	 Zzq7fVk/peHSa9wuV9wFU/LExStJvdA/zaharDs5aX5ReuFpfgGkdmyth/tWJJbqKE39p
	 8rck0EO4cg/mZ1C0TpHhYRP2LqA5vZSHG/1EVJQCAK73GlezQkFBQSAG0Y4szL2sZdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NdRWYurU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.21
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010021.outbound.protection.outlook.com [40.93.198.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0CC606A31A;
	Fri, 11 Dec 2026 10:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NdRWYurU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hiu7c0q5MONWBpWSKs2LJTEH3cUEfjpw2Db+NvelIz1FbS8BPQXcNBWodcUdGLduJhfXopZnGhres2GqVqIXNWEhoP9w6k/oVenaTCQPOyqmB90j5GMGYsfKhi7qMEs5ffTNKsnaTYZEUnZebv5uCyiBkHeP0Hn3f+BpXdV8fMjC5LqvpTrIYT3Cgyz82jOK23UmO4Eeps4tRl30MkPgusHczrEOcWoRcwJD7SWYh0T+cq9x6o0qP2QhXZZA+0BLTbSu0KZUNEhVfxtrCcNlBQflYpYKjBbc+dflud1MGLJbFa8ArA83wugrV9KNhtASRQPhPL2xBehUCQIUNUdkfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l5go8DXVwaM1jNHVyOgx0ZZeqIMycHUou7/aQtzeH2A=;
 b=neXKO5CKa/z+Uijs/f0vWtu+YtbggkMxT/qf8S4MHe5vfUAAX9cDzAxp27xbt0/UL2G8C6RYdxREr4htF4YeX2AMLwNspefimBxgZqLlqSJOrngy2k+hxTc/gl++RXidKkCzVt12mdh1U1c+aJrEm1bFcF9vg1wHnlTOKfMRgF+AWti82z9FJPKMGrFBaosVU3K2u3fyxzFG2HkPV9rI/W+KhP5mYRkHQYu9GBjMAAdO3kZckIpwGueOoQcTJH8oSRMqxZQfeIE5OTsI1tXAKgcaWrxuM2g2QHSnEzkYSPLxVYepZ3Ulw+o9Lewm2Il+0eeH4e32Ea45kYCiWdPgDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l5go8DXVwaM1jNHVyOgx0ZZeqIMycHUou7/aQtzeH2A=;
 b=NdRWYurU+MpmGNyPimD9kiNWqSangJViiVHFMyv0Bk0qjrkRrvZXHNz2HGfjb4iXpBiZZbI38rxz96MLo8a99nbDCz6rU3o4pK5+lOeiLqs4qS97WDFweR6VCGR+2r7k11G7/K/w0ejltHhJZ3pvH+vciimO9B96F8VRbd7KJnw=
Received: from BY3PR04CA0016.namprd04.prod.outlook.com (2603:10b6:a03:217::21)
 by CY8PR12MB7361.namprd12.prod.outlook.com (2603:10b6:930:53::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 10:39:51 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:a03:217:cafe::2e) by BY3PR04CA0016.outlook.office365.com
 (2603:10b6:a03:217::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 10:39:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:39:50 +0000
Received: from aiemdee.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:39:36 -0600
From: Alexey Kardashevskiy <aik@amd.com>
To: <x86@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-crypto@vger.kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Aneesh Kumar K.V <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>, Jiri Pirko
	<jiri@resnulli.us>, Tom Lendacky <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>, "Steven Rostedt (VMware)"
	<rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski
	<kuba@kernel.org>, Vincent Donnefort <vdonnefort@google.com>, Randy Dunlap
	<rdunlap@infradead.org>, "Tycho Andersen (AMD)" <tycho@kernel.org>, "Ard
 Biesheuvel" <ardb@kernel.org>, Eric Biggers <ebiggers@kernel.org>, "Michael
 Roth" <michael.roth@amd.com>, Liam Merwick <liam.merwick@oracle.com>, "Pavan
 Kumar Paluri" <papaluri@amd.com>, Joerg Roedel <jroedel@suse.de>, "Pratik R.
 Sampat" <prsampat@amd.com>, <linux-coco@lists.linux.dev>, Santosh Shukla
	<santosh.shukla@amd.com>, Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>, Fuad Tabba <tabba@google.com>, "Xu
 Yilun" <yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>,
	<aik@ozlabs.ru>
Subject: [PATCH kernel 2/4] crypto/ccp/tio: Do not ask the TIO code for the SEV-TIO command lengths
Date: Fri, 11 Dec 2026 21:38:11 +1100
Message-ID: <20261211103813.3880585-3-aik@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211103813.3880585-1-aik@amd.com>
References: <20261211103813.3880585-1-aik@amd.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|CY8PR12MB7361:EE_
X-MS-Office365-Filtering-Correlation-Id: 460870ce-98c6-4848-a7cc-08df577315e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|23010399003|36860700016|1800799024|376014|11063799006|22082099003|18002099003|3023799007|10067099003|261021121427099003|260925021911599003|260925021311599003|56012099006|261026140227099003|260925022911599003|261021123027099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	naYd547xCgE29PwCjwNlPxcEm4wVYfclbpkMHOlNEepcS+1if7fAS2C4jdP9jcrZTeYQxRRIB1qhix8M//Ff8yXYGh6PYGUDKxg4ThivUUce25W0T/WmD1u4uW8FhOjufDI32V5i/qfE/RyDw/5D/clsjNwnP8kZn5OhJI4YXvlk1FSmY25okdGGUH0LGeWUtkjbKK/PtIVdZEYrftITHU+GqriM/w0uj1Ro/GYyiU0MJm9PUlJnEIchxTBII2lQ2QwH89RS1ZbqZXor/OlgdDUAn1bWcw4GxlrNgs6EQ26q5pu5IC7qTedcqL8Aq3mWs1neUidIYzqx09vW5V2QaeeArmas7xzlQhOHlsqP5P6o6FeobDNTLutmhQK661Q5Fye8wIAXb5PvPuygxk4p+wYGSni4i1yoElqCkYNTaVzYgatYToMBPBp2X0hRfu0WT031IOYhvE+8/yDFM2Ly4FF1RZFmFLl1jU5vS6XoAY0X6O1aCsWDhzucsnMDC9E65W/W6xrsJJKxwKFDv6Q35mEVC1WrmgquRwUq4+1ULY3pcNYmCfWq8CFvqSKQT9TXL4Q4amIAYhXCdDAFw8oqQQIecKpxPw7egHB0SIjv2vge3Sj+8+DHibrNVGfQi2NJzz3u1zg/p2HipSYtpsMHTCV6SpIb1WcS7W18ywZc78zW5x/4c/4rgwzr2Ohlu4XMticvl34xuea9sdjgxXK4lw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(261021121427099003)(260925021911599003)(260925021311599003)(56012099006)(261026140227099003)(260925022911599003)(261021123027099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fIRkbZ+LZfeZY9fCfrUL8r1xIja9xt9hdRZpC5nQduE6yp0kKDzLnKPKlnF/VfXOJ3b11spjZcFOhjDg9HjBEYfKJgbhZTUMn9BWrSYVb9hp1iRM4P81AtjNyHIjBj2PatFzj6lLogXj3zM068HBjTZjvxY975uq0fKj58KjDYApSSYoSnhdCyYl9lwYkib+jktOWS+E9xLRMQvpErzbKa0nl24HOyUtGRIhsbpJIXqZDObp7G/WpjLvbXkritlrB8cYPtwdBBdS4EiVwtvV/Db14eQ1nNoZu3GQrFVoLuX55aMAaMUlC/UzE+KzDiUi5DMZAfZ8DDOL6UPKJCzoV3dZ3Uk8HqSjfUmUUm/lo3XQioURMO9/NHfkmZuCGF6q8iGPmopicZV+BzmaJNq488Cb9bC5HxPtJFBj8lJZTZqBgU9T1EHHsiOQBMTBN41T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:50.8952
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 460870ce-98c6-4848-a7cc-08df577315e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7361

sev_cmd_buffer_len() asks sev_tio_cmd_buffer_len() for the size of the
command buffer of every command it does not know, which makes ccp depend
on the TSM code and its list of commands.

SEV-TIO commands start with the length of the command buffer so take it
from there. This is done only for the SEV-TIO commands, i.e. up to the
new SEV_CMD_TIO_MAX, as the commands which may be added later are not
necessarily SEV-TIO ones and may have no parameters or length. The rest is
treated as having no parameters, as before.

Since the length now comes from the caller, make sure it fits the command
buffer page. Remove sev_tio_cmd_buffer_len().

SEV_CMD_TIO_MAX is added before SEV_CMD_MAX which stays the last one.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/crypto/ccp/sev-dev.h     |  1 -
 include/linux/psp-sev.h          |  1 +
 drivers/crypto/ccp/sev-dev-tio.c | 13 -------------
 drivers/crypto/ccp/sev-dev.c     | 15 +++++++++++----
 4 files changed, 12 insertions(+), 18 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index affeacb154537..7e288c499a270 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -79,6 +79,5 @@ void snp_free_hv_fixed_pages(struct page *page);
 
 void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
 void sev_tsm_uninit(struct sev_device *sev);
-int sev_tio_cmd_buffer_len(int cmd);
 
 #endif /* __SEV_DEV_H */
diff --git a/include/linux/psp-sev.h b/include/linux/psp-sev.h
index fab62228f9817..4f8060931517c 100644
--- a/include/linux/psp-sev.h
+++ b/include/linux/psp-sev.h
@@ -150,6 +150,7 @@ enum sev_cmd {
 	SEV_CMD_TIO_DEV_RECLAIM		= 0x0D3,
 	SEV_CMD_TIO_DEV_CONNECT		= 0x0D4,
 	SEV_CMD_TIO_DEV_DISCONNECT	= 0x0D5,
+	SEV_CMD_TIO_MAX = SEV_CMD_TIO_DEV_DISCONNECT,
 	SEV_CMD_MAX,
 };
 
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index a424fc4a9e9e7..c8c00e4acc1a0 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -847,16 +847,3 @@ int sev_tio_dev_disconnect(struct tsm_dsm_tio *dev_data, bool force)
 	return sev_tio_do_cmd(SEV_CMD_TIO_DEV_DISCONNECT, &dc, sizeof(dc),
 			      &dev_data->psp_ret, dev_data);
 }
-
-int sev_tio_cmd_buffer_len(int cmd)
-{
-	switch (cmd) {
-	case SEV_CMD_TIO_STATUS:		return sizeof(struct sev_data_tio_status);
-	case SEV_CMD_TIO_INIT:			return sizeof(struct sev_data_tio_init);
-	case SEV_CMD_TIO_DEV_CREATE:		return sizeof(struct sev_data_tio_dev_create);
-	case SEV_CMD_TIO_DEV_RECLAIM:		return sizeof(struct sev_data_tio_dev_reclaim);
-	case SEV_CMD_TIO_DEV_CONNECT:		return sizeof(struct sev_data_tio_dev_connect);
-	case SEV_CMD_TIO_DEV_DISCONNECT:	return sizeof(struct sev_data_tio_dev_disconnect);
-	default:				return 0;
-	}
-}
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 06f09d4dfe21a..07dc237bcdabc 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -200,7 +200,7 @@ static int sev_wait_cmd_ioc(struct sev_device *sev,
 	return 0;
 }
 
-static int sev_cmd_buffer_len(int cmd)
+static int sev_cmd_buffer_len(int cmd, void *data)
 {
 	switch (cmd) {
 	case SEV_CMD_INIT:			return sizeof(struct sev_data_init);
@@ -253,7 +253,14 @@ static int sev_cmd_buffer_len(int cmd)
 	case SEV_CMD_SNP_COMMIT:		return sizeof(struct sev_data_snp_commit);
 	case SEV_CMD_SNP_FEATURE_INFO:		return sizeof(struct sev_data_snp_feature_info);
 	case SEV_CMD_SNP_VLEK_LOAD:		return sizeof(struct sev_user_data_snp_vlek_load);
-	default:				return sev_tio_cmd_buffer_len(cmd);
+	default:
+		/*
+		 * SEV-TIO commands start with the length of the command buffer,
+		 * other commands which are not listed above have no parameters.
+		 */
+		if (cmd >= SEV_CMD_TIO_STATUS && cmd <= SEV_CMD_TIO_MAX)
+			return data ? *(u32 *)data : 0;
+		return 0;
 	}
 
 	return 0;
@@ -863,8 +870,8 @@ int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
 
 	sev = psp->sev_data;
 
-	buf_len = sev_cmd_buffer_len(cmd);
-	if (WARN_ON_ONCE(!data != !buf_len))
+	buf_len = sev_cmd_buffer_len(cmd, data);
+	if (WARN_ON_ONCE(!data != !buf_len || buf_len > PAGE_SIZE))
 		return -EINVAL;
 
 	/*
-- 
2.55.0

