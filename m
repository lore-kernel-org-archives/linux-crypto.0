Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514261;
	b=4EFygkK1jjki2S1gK5U77uP1jujpanTNDWy8zFOjc2kao/aZvjcN0RaEeLGWLcHyLa/Y
	 DCiCbGzV80IZYED/pxnbt93srgM4hhYfDJ7k5JHKGUOga6/roZXtgg+xztI8XPxTd+ggK
	 DNTw8jjfHCAEHcNYBlwRR0+na9YoQQImfikY7rRyCJkjRsrmktEU8zykSS0FjDGtCHcRt
	 OmpLFzq2umFN7/pv+sA7BFev2uK/ekGTdACUDop/g56ZwC77R43qttNUqsHLWiuHIbKnT
	 FN+JOKTVOvt4dcxU0en40tlbx0mS5w3f/dT6kTr3neRVBfUapBQJ1F0ukCiFIb5ogFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514261;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=st/X0Tn+m0qBWoWScxccBSVEHiUbKBbgTCGVoapvYeQ=;
	b=SV/ruNSQLK7mSP/gzyW3/+59KD7oEQ9KNHmpfoJU+THXp9FceM7POtfE3JUtKiAMXh0u
	 Ds51RGAmnvDcstHW6x6085dsiM2hlTFibTsNZbIZIMz6juqH4Tp7fY1WB+zrmiKUc1pYU
	 jDOAgcGBiIK5+S/XDvOQ63E9dWeDprDe3UAUHaqFSsobM9BK8SNNK4RNro946/ZF/r1n7
	 /VSTHuoUjz+tKwrIHGcFzsCl7VSzJ4CdJzznLDys7Lx0lYmfDv9UeQNt74K5GBUsPGX3L
	 iGKdetIyd3e0Uq96JaF5MLcchTTUEWqF0TpYiK2tjns2B3l/m5cOzpytXUhssW0DKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB27606A688;
	Thu, 17 Dec 2026 13:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB27606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0f7623befa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF
	CIE_UNKNOWN, GTI_FG_BS, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:afd4d228-caf9-4012-aa7a-0304f885318c,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:afd4d228-caf9-4012-aa7a-0304f885318c,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:f5b28145d1d99ce6302c2cd206a000b5,BulkI
	D:261217213046E7HZ3CHS,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:ni
	l,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0f7623befa1e11f19a56ed5b684f684d-20261217
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 388727971; Thu, 17 Dec 2026 21:30:44 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] crypto: af_alg - set ctx->more on partial copies in af_alg_sendmsg()
Date: Thu, 17 Dec 2026 08:30:39 -0500
Message-ID: <20261217133040.2983234-2-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217133040.2983234-1-maguicai@kylinos.cn>
References: <20261217133040.2983234-1-maguicai@kylinos.cn>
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

af_alg_sendmsg() sets ctx->init before the copy loop but only updates
ctx->more after all bytes are copied.  If it sleeps in
af_alg_wait_for_wmem() or returns a short write (copied > 0, size > 0),
ctx->more remains false even though more bytes are expected.  A
follow-up sendmsg() then fails with -EINVAL, AEAD can process a
truncated message, and a concurrent skcipher recvmsg() drops
CRYPTO_SKCIPHER_REQ_NOTFINAL and clears ctx->init.

Set ctx->more = true before waiting for write memory and on early exit
once copied is non-zero.  Errors before any bytes are copied leave
ctx->more unchanged.

Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
v2:
- Only set ctx->more = true when copied > 0 (before af_alg_wait_for_wmem()
  and on early exit with size > 0), leaving ctx->more unchanged on
  errors before any bytes are copied, as pointed out by Herbert Xu.
- v1: https://lore.kernel.org/r/20261207133609.1453470-2-maguicai@kylinos.cn

 crypto/af_alg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index 097e20abc9871..a5be6b79148d3 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -1061,6 +1061,8 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
 		ctx->merge = 0;
 
 		if (!af_alg_writable(sk)) {
+			if (copied)
+				ctx->more = true;
 			err = af_alg_wait_for_wmem(sk, msg->msg_flags);
 			if (err)
 				goto unlock;
@@ -1120,6 +1122,8 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
 	ctx->more = msg->msg_flags & MSG_MORE;
 
 unlock:
+	if (copied && size)
+		ctx->more = true;
 	af_alg_data_wakeup(sk, min);
 	ctx->write = false;
 	release_sock(sk);
-- 
2.47.3

