Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650590;
	b=ea+Guti4moGNrpW4JALhPkrfZYZ13f0hz8WVXVQ6WoTFS/jEtkf9yYP2h4XCT+9wZTgD
	 xbdL/h91xLQZueLmBtz4c2p4Jo30MUgK+MsIr24qgOn0iYnLjabNS1vYyEGt+rlDfpPko
	 aceUyecVq5YGYUg9N2ax1c72CAZffIdaqp/pcvZn6i6IdX0SK23PKec41qk27fv61KC3u
	 XdzTAT29PLR0eBnKF7R7KQ1qR9tWHX5ivV2vcJOc9TUhsAOBNuMSwzqES3P20QApIWnMg
	 uPDOMjrR90n9qgsj38DgvKdOJB32vW33UAIYpROAWsryEhJv4g8ZUItjv+0Sr/Iib+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650590;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UcAMzdcU8PwQdzjoVe0eiUNdkyoMD1mCwAgUf5Jiz5I=;
	b=E7JItcx/RcIT6o8T3dqcfS3Ad5GQ5si7tbvoaf0dGKyYIn1nbCtFgj/3W0rDe6iK+Nrm
	 QOyovEz17ZxrP+emgrMuNfKUlU1WS02OfUZ+EM58NbjXsUaIGmsV6+bpKv6yeVBVQ4qBP
	 r/6cXl1dwbJd+GAGVSusvc6l1Ak/xP6ZGD38yKQ72tSdqXPLPBd9tGfG4KLxrDd5T1pKX
	 wRv5ige1KG+acNpmA79g9YHUAj1EQEa9vlx/4NcmGutBAi890G0rK4LqiRqThN+FWo/5s
	 tx3QXTQEV8vGRKx4oBosbT3bW73MCqAFIW/LzyssFh2xpF0e3dJlvPRyTKwZxXEdwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FA0606A332;
	Mon,  7 Dec 2026 13:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FA0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2b285240f24311f19a56ed5b684f684d-20261207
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
X-CID-O-INFO: VERSION:1.3.19,REQID:3c2c8526-dd1c-49d9-9f01-cb8c1e6ed601,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:3c2c8526-dd1c-49d9-9f01-cb8c1e6ed601,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:9dd561e0783f22864c6ba64adf93489e,BulkI
	D:261207213616RX4TPY24,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2b285240f24311f19a56ed5b684f684d-20261207
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1551567458; Mon, 07 Dec 2026 21:36:12 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH 0/2] crypto: af_alg - fix ctx->more state and sleep deadlocks
Date: Mon,  7 Dec 2026 21:36:07 +0800
Message-ID: <20261207133609.1453470-1-maguicai@kylinos.cn>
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

Two fixes for crypto/af_alg.c.

1. Keep ctx->more set while af_alg_sendmsg() is copying.  A short write
   can then be continued without -EINVAL.  AEAD no longer processes a
   truncated message, and a concurrent skcipher recvmsg() keeps
   CRYPTO_SKCIPHER_REQ_NOTFINAL and ctx->init.

2. Wake the peer before sleeping in af_alg_wait_for_wmem() and
   af_alg_wait_for_data().  A blocking sendmsg() and recvmsg() pair can
   otherwise wait on each other.

Applies to cryptodev-2.6 master, after "crypto: af_alg - wake up
waiters on zero-length final message".

Tested on arm64 KVM with KASAN, PROVE_LOCKING, PROVE_RCU and UBSAN,
using cbc(aes), ctr(aes) and gcm(aes): short writes, concurrent
streaming and the zero-length final message.

Guicai Ma (2):
  crypto: af_alg - set ctx->more while sendmsg is in progress
  crypto: af_alg - wake peer before sleeping in sendmsg and recvmsg

 crypto/af_alg.c | 62 ++++++++++++++++++++++++++++---------------------
 1 file changed, 35 insertions(+), 27 deletions(-)

-- 
2.47.3

