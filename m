Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650589;
	b=TOiHynyrrls1qw9kYifrT4QynGTTkL+bbauaKXlxWGpKabLRzQF8SqLzjWpBdkE0Jh5O
	 cK8xm346Rm188tsRBcsrroo459dryZWt9cNGofcp90fT1PZIIQODZWs+bbD4Q+30kE0oa
	 L4vXDXjSfZH1eYEg/FegkDsP5ZLH9vE4I1wM9zov0vtpGk8v8g2gS3wqhbQ+5NJC39zkk
	 bMMdWrMbCJvSbJRVSTnkWQw/D2V8hAQQrO6/kHpLeDTswqund/G+OwRMmnZd2ZJGsNyKL
	 6dSq3+TMvzrIL1OTcIH8UymExOyUorAdZeLtYSTcwz2V/6jds6XTVT1rORJTZc1gaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650589;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0F+buzIQoVTTCIvU/DGR8D7eLzAQpC8pVbsLF6fCV6k=;
	b=ddYoX0+gfnCWjFsv60sbSPy1a9zxlMmWlH/62rM8ncovm1ugMfI2p5wvL9TYHDHud4Nc
	 YO1X93cXxT8dt6aG2lh3EHDjeGngpn6q8w4hymUsQjv/hjICWMQUk1ApPH/dx5FVCNUYw
	 76lzWw+e4XmCkU4s9tcUaXoq+fqjtmXu5BhiCUgTjjmr0oO1/6yyVjL7ugQZo+sjINS2R
	 7LCf+FxvDVa9B0zaE84j3dhIw+uv+2iQxBHifn4D9y6jKM2ojJiI04AVECZt30/egsmCM
	 FkHf7gQt/NidpbvrgDkJCyhKvu6dHJW+UkfpNfIUnzW8gXi+iLhiHsaXwI11noGAOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6134606A321;
	Mon,  7 Dec 2026 13:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6134606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2b3b34d2f24311f19a56ed5b684f684d-20261207
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, CIE_UNKNOWN
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f7e9ff42-cc41-454c-a8eb-dd711f805877,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:f7e9ff42-cc41-454c-a8eb-dd711f805877,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:4c77daabdf5609495cc156fde5353c82,BulkI
	D:26120721361657X48JRF,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,B
	ulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR
	:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2b3b34d2f24311f19a56ed5b684f684d-20261207
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1120474995; Mon, 07 Dec 2026 21:36:12 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH 1/2] crypto: af_alg - set ctx->more while sendmsg is in progress
Date: Mon,  7 Dec 2026 21:36:08 +0800
Message-ID: <20261207133609.1453470-2-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207133609.1453470-1-maguicai@kylinos.cn>
References: <20261207133609.1453470-1-maguicai@kylinos.cn>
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

In af_alg_sendmsg(), ctx->init is set before the copy loop while
ctx->more is only updated after the loop completes.  If sendmsg()
sleeps in af_alg_wait_for_wmem() or returns early after a partial
copy, ctx->more remains false although more bytes are expected.

This leads to:

- A follow-up sendmsg() after a short write (e.g. MSG_DONTWAIT or
  a signal) hits the "ctx->init && !ctx->more && ctx->used" check
  and fails with -EINVAL.
- For AEAD, af_alg_data_ready(ctx, 0) is true before the message is
  complete, so aead_recvmsg() can process a truncated message.
- For skcipher, a concurrent recvmsg() draining ctx->tsgl_list while
  sendmsg() sleeps in af_alg_wait_for_wmem() runs without
  CRYPTO_SKCIPHER_REQ_NOTFINAL, and af_alg_pull_tsgl() clears
  ctx->init since ctx->more is false.

Set ctx->more = true before the copy loop when size is non-zero, and
continue to update ctx->more = msg->msg_flags & MSG_MORE once the full
message has been copied.  Zero-length messages skip the loop and update
ctx->more directly as before.

Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
 crypto/af_alg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index 097e20abc9871..6d08c0bb677a2 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -1020,6 +1020,8 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
 			current->comm);
 	}
 	ctx->init = true;
+	if (size)
+		ctx->more = true;
 
 	if (init) {
 		ctx->enc = enc;
-- 
2.47.3

