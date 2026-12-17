Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514254;
	b=ZHAvbKBrsrslE1AzMLShoPXzXuAWJuAU78K13KxYNVciOmS3FQpmzv8Cba6HDqJduwEH
	 eWE/scukhA562s1PFn1BGurbw4OfquAeK1+lNsAq23k80Megb3CdAH0SX89DdMqZL+Hqo
	 yUlWBOGwG/E72rB+CyZzjRBit6xBKZT33qwu5/+kkfk1620YVsyKCQHc5V9vz2jYk6vOn
	 JScvzu86Mb9LeNkZR2A1pfk9gysZ1Rpnb6ctpY/jq3mnNmy3XLMJ56IKDUcTzIS5GTFFU
	 EKzWB4BV69i/0YCxlBBRPJb5Ut8MtJZNfUbml8qF2hG3eOdzV4yFWR51W2wbThkw3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514254;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6BlqZ7X6GcbnUW9H5kT3KFIYYRT89NCERLKDuMIOSHM=;
	b=FIunzm1Nqxz6O0z3T01CCCcW+wzk/od8sYG4ofYujX2n3cnJg/I+suodFZK14921P4cn
	 vfSTH9EW6A0r+8Iw3x2wJZovTFEDmVOSBxevhRiF435gHGV4ZEqmhbqzLsynGdtzzhN58
	 zTYj/xAA36WIwOfb4eUku+ile9ScLf/+PQFqH87pBppu55HY6QaUp/6TS6Hlg+xXk+oGe
	 sKAOICyT3UmQZalvKnjeal6fD/sHGMVjfxFLaOetALfDiS+N0ipUs1iMCPzf7kb+DFSi9
	 ERuj4UuADgD/o00mPlt9D/AK4wB97VzmO1Zl7dh9/jCIQ03xurKMERKSYTsbfRqvdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4825B606A680;
	Thu, 17 Dec 2026 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4825B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0f62db42fa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF
	CIE_UNKNOWN, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_T1
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:11c64625-b678-40e9-8630-229e2459a926,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:11c64625-b678-40e9-8630-229e2459a926,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:a0965991c90ffa8a97eb47212f4bb251,BulkI
	D:261217213046XYEJETND,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0f62db42fa1e11f19a56ed5b684f684d-20261217
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 442985861; Thu, 17 Dec 2026 21:30:43 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] crypto: af_alg - fix ctx->more state and sleep deadlocks
Date: Thu, 17 Dec 2026 08:30:38 -0500
Message-ID: <20261217133040.2983234-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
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

Two fixes for crypto/af_alg.c:

1. Set ctx->more = true once af_alg_sendmsg() has copied data and still
   has remaining bytes, so short writes can be continued without
   -EINVAL, AEAD does not process truncated messages, and concurrent
   skcipher recvmsg() keeps CRYPTO_SKCIPHER_REQ_NOTFINAL and ctx->init.
   Errors before any bytes are copied leave ctx->more unchanged.

2. Wake the peer before sleeping in af_alg_wait_for_wmem() and
   af_alg_wait_for_data() so blocking sendmsg() and recvmsg() do not
   wait on each other.

---

Changes since v1:
- Patch 1: only set ctx->more = true when copied > 0 (before waiting
  for write memory and on early exit with remaining size), so errors
  before any bytes are copied do not alter ctx->more.
- Patch 2: rebased on patch 1; no functional change.
- v1: https://lore.kernel.org/r/20261207133609.1453470-1-maguicai@kylinos.cn

Applies to cryptodev-2.6 master.

Guicai Ma (2):
  crypto: af_alg - set ctx->more on partial copies in af_alg_sendmsg()
  crypto: af_alg - wake peer before sleeping in sendmsg and recvmsg

 crypto/af_alg.c | 64 ++++++++++++++++++++++++++++---------------------
 1 file changed, 37 insertions(+), 27 deletions(-)

-- 
2.47.3

