Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.61.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020153;
	b=W/9wKOHH2sfIYhD2OTDRaYR8+++3mCc6WlV156AfazVs/gVIE5t5JVNfp3DdrfhPyJeG
	 TASLdMUm2Vay5hvj8Gg7ZjeTK3iZdkDKjh3uDxOw5I9gULVl5el003uRYUQmqeGGOhg/q
	 S3xRfaI/x3bVNe0wSoOXvmZT8y7t5NfnZPOIo6ArVXHxAw2MRLyx4BsloBkVqFxkgxZvy
	 TfKMoZDOVNS7PzH3QL/KAiVTJMs6OFBsopHASsx/EAFFlzJsyPbOb9hjmTtRYx61/6UHQ
	 HvUFSuEZYCu3rvzMPqUHtKRZYMJTL5Pu3WwUhpG5by/0Lr5Z+knzeEce1yf3H7v0hSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020153;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=/0mhPj01jYciMNIS3v4D8R62f4Kv27ZLnnjl8phcSXY=;
	b=jR0Zo5oVCUBvM1S/kV6cnIJGY27iysuwyAjJc6c6BU/t/xprR7r9hNc431cm1dltkKUn
	 6Z+2Cfcac8HinsebZGEkozgtFQEqewvqYxAMj1NVnpuspW/rYirBOeWaa1KTyRj2cxNUr
	 HN7YBoc5rBIoCWEfU19p0t0Ga1d27HtMWu1ZvCQ8ECuqYUM6us9gdyu11QDhFFPVOvr0+
	 7Ka9T7CW89AMyBLpIBWwxz0Z7Vn/s1wfb2YE2RD+GNS0geuM4UqHDsyHadi+zUZ9dJ8Fn
	 8Wmyhm6zQSdsvc4BTrymBephfBT9j/IGn7Wmywl0NCjlWyitYwhof2BAbHxk+kmTyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.61.236
Received: from prod-dose-smtp-1.daouoffice.com (prod-dose-smtp-1.daouoffice.com [35.216.61.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C770606A327;
	Mon, 30 Nov 2026 06:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C770606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-1.daouoffice.com ([10.37.10.8]) 
          with ESMTP id 1796020044.491963.139660747404864.prod-dose-smtp-1
          for <>; 
          Mon, 30 Nov 2026 15:27:22 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	andrew+netdev@lunn.ch,
	csh0052@gmail.com,
	oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: [PATCH ipsec-next v4 4/4] xfrm: add ARIA GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Mon, 30 Nov 2026 06:27:22 +0000
Message-ID: <20261130062722.7504-5-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130062722.7504-1-his1415@pribit.com>
References: <20261130062722.7504-1-his1415@pribit.com>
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
X-TERRACE-SPAMMARK: NO       (SR:9.75)                     
  (by Terrace)                                                   
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796020044.491963.139660747404864.prod-dose-smtp-1
X-TERRACE-CLASSID: Terrace Spam system                                      

The kernel crypto API already supports rfc4106(gcm(aria)), but XFRM
does not have the corresponding algorithm descriptors.

Add XFRM AEAD algorithm descriptors for ARIA GCM with 64-bit, 96-bit
and 128-bit ICV lengths.

Tested with strongSwan using 256-bit ARIA keys and all three
supported ICV lengths.

Signed-off-by: Hong In-su <his1415@pribit.com>
---
 net/xfrm/xfrm_algo.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/net/xfrm/xfrm_algo.c b/net/xfrm/xfrm_algo.c
index 98ef2c48982a..d74f86d4e672 100644
--- a/net/xfrm/xfrm_algo.c
+++ b/net/xfrm/xfrm_algo.c
@@ -82,6 +82,42 @@ static struct xfrm_algo_desc aead_list[] = {
 		.sadb_alg_maxbits = 256
 	}
 },
+{
+	.name = "rfc4106(gcm(aria))",
+
+	.uinfo = {
+		.aead = {
+			.geniv = "seqiv",
+			.icv_truncbits = 64,
+		}
+	},
+
+	.pfkey_supported = 0,
+},
+{
+	.name = "rfc4106(gcm(aria))",
+
+	.uinfo = {
+		.aead = {
+			.geniv = "seqiv",
+			.icv_truncbits = 96,
+		}
+	},
+
+	.pfkey_supported = 0,
+},
+{
+	.name = "rfc4106(gcm(aria))",
+
+	.uinfo = {
+		.aead = {
+			.geniv = "seqiv",
+			.icv_truncbits = 128,
+		}
+	},
+
+	.pfkey_supported = 0,
+},
 {
 	.name = "rfc4309(ccm(aes))",
 
-- 
2.43.0



