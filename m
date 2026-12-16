Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420905;
	b=aVNcgSNLh/fh0GJBcPFFkMjzyT+n2fUzpmM5b3rXhFPA0npxgFINoO1vzXGqEDLesJNI
	 bpqsYzucJPws5qYEH6ult92ETlCLQj+kJsV/ZE+MqO42KcoMfLWu+y2Oouj6W36R2OB/T
	 zVkaayhh879waX2dkH9lWwPBSA4qBhtlfIVK7mSMt62j7b0/pdWvQkzf+QcjnrIgLwPTy
	 4eUAoDChj5x8pCKNfWfLN2SuxClRpaZPn8f3QMlPHhfi7b8QM0DSDtzszKjM+JQ4v69sJ
	 1HRjL8I2Wr8iCjmTV+EZszUKYjoIz4csxJ34JwJcXMndFybRmNTNfB9w47DzxAAOUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
	b=PGDi7C2sqypFEKFKveJjkzQGsbHebHPKIZx9HzgbfzWFWBDwx4e/jVZ+4Q9KcCHFL74D
	 2BS7OfEOJvCYLQVgPWSN3RA3eFI6boIga14jiaP90btNt15AZGag6DP+beCnAG5ikUECR
	 zdy3js7Mng5SmKGy/6u/towQLoNmyEHXzJZkfFFYbcsZSg9AjiclUbw5EWgy9IBki1A3a
	 Wj1rZzwopPZgUfRUc0iGXQy8YROAWbUdCA+gFIyjCR71DtQV0RuqNZWa1CrcTieSV2NB+
	 F1I456FNAiZtgL1Hopz1+nDvv0/S1OLZMRk5sVxrZBj1B+4+LqAexzdx/eBMzcewTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBjkeMyG;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853D0606A337
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853D0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBjkeMyG
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f533bc59c2so1093145ad.0
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420905; x=1798025705; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=JBjkeMyGxpgM6Jf5cP1GRqRV6ufpXXq4iDA3g1+JZ4qIlaSZlo28ynIxpVfV06S4ie
         fsPaPUlTRoQdWv87iAShAKZh0QQARVspdTF9qERemEleuyIONJfuE9TtlSbAZ6HtbioY
         J75TVKzk0/tECMCvtKD+gzcDvDtwOpig+2tpOPp4TAwcTwaTDWvQfJnfAXQfz3xDCQrT
         xDk7htoQppPiAl+gtWurcAN7sIOOoVlnl4HZtvUBpo41ghRBcUtJbRl9g4CyDA1omgnl
         VASIQ1C0KxaroHyMM7izPYnvHypVGKTOyqWQy5ar2Qjmh/qds5TSZuyZ4CYpUS40WX4F
         qS+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420905; x=1798025705;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XA1U/GwqjfA5m5wZjJWW15riV6OFOZ4f55nESRipbC0=;
        b=ABZWVi/h9ncNoPKq6+GOGwKePySXAwpXuhAIfglPwAyfjf1+rZeV8Jn7beWU8iGQ4h
         Pzp4FZiFpkbEFvkI/+zl4VlE2gJSaP0riyyb3UpA8prdMBW/qVcI0xNY+CAwTX6P6r9w
         gn9/ZybmSbbzftJ71CORQq7PQpG0xQpCmDf9XXdLSsDiHxodtD/6wtO81kuO9xjmjYZw
         3Zz76Sus8Kla5/0ilwyycFqu4eGAF9rolJQDQq1ulYDP+O94fdCvU7pu5rptN9eEojho
         7hhKacCwMj6wh/MWRam9JqMVOxEiTTIG6IzyEw6XsrSgrmrgXSj+UM+kCnxFN06vNTmn
         wFuA==
X-Gm-Message-State: AB4q+uHnCEEGKLoJgVE8lfbar2K7YVc/74fcEgRaDtjFOU6k75oMNIzx
	MFaVKJc2AdqK9aO+FUw2HL40ZbbY26EoNnX66gTqZ0zIGjPfnW4+ZBnh
X-Gm-Gg: AZFdTZfv7ctjXI3x6/5bpB5TvhZdy/WnMp6QzqzO9OAr4Ks08LilUnebaPElKBHbWcK
	IOkGxAhZLY98dWnDWU8U2tXVT9/VVRqp6lq547g3U9i+hpE98K4rxGcB9z26X4UtdJ1SY9mGIWf
	TtAQdn7AFSzAuMbnIqDsmmi/7NMsVMt7oE4cCgNJOE8Lpt1MSBhLgXEidP1OIz3tdwA0s3hPr8N
	ZgVLir3VQFyNwQCrxRiBpX6ZX6ubH+zGJ15O7MomWjkNLaQWC/Xmg/y+1i46nsR01NF/ot8dfXN
	Y3FUT6r9bz2uMbc+Gu55lyNWTY6E6B8//PZGhXC4xROW8h0tWQs2pcYwidtWDWk8zg6+he1lfDf
	ey5r8eHUo2PVjwnmv+FnXqMK2WMEFzkvRcVlE0srovcH+5JVY/pcZHJrqfUCmum+UBRhbTp//D8
	qahRewCRG/L1u7m/NLZXG0T3Pcn1bNIvgPEhgyuyrtmYcwX4RjhExUlWqAQkuBgq5m/qapPn9pq
	6tnBBeI+SZ0PqcmbFGWraHJb6NL++nqXy52ruBm++OjSoq8ysYrNQWr4pVX+Z9W7FqUXfBcJ5Od
	ZDR0ngZpopEsUS2H92+22Q6Ov9IZZQmdRRVRoOJde+vZxrtSPfErx2o=
X-Received: by 2002:a17:903:1aaf:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f51f2945f4mr19061415ad.32.1797420904826;
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:04 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:26 +0700
Subject: [PATCH 2/4] crypto: sun8i-ce - fix comments for struct ce_variant
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-hmac-v1-2-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=1184;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=PG/VzRlpAf4gJrKOo+PqgJ74H0zW0IohUP/kSF90a64=;
 b=ZIhMjycTDg4f0l0IjfPZvUM+OTUWvCawBTkxvpMJWMOuUbtOwG246Gc7pbnRucUjLZvZBNeux
 zKp2EsuURXjCDXKmpQx54Pymk1cLqHY8WL/YpQ8g6tJdGnDN1bQnpFt
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 60fdba963023..349d0736e0e3 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -128,10 +128,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register

-- 
2.53.0

