Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373486;
	b=Og7iP+OZVPq6FfotKfxA/0k+JmbsSNO/WJogRIpg+y4eFhfQztYJ2UhM0tpq7crJuChS
	 ruaysRUcFgwO4358lxkAJDUcl/ofzrmbZGeB2BZ10bJB/GqJpVc38MiwVAxaddmmTjsI+
	 RuiqaauNnuhuaZyi355dbsImrvyogBPdPU0+1L2RjEulOmfce4DRM/H10sm/2luSxmmZJ
	 fhhWa5COoXFA4IBYfXPGYVzvyhZUAmkgDg6BH2J5O6/z+d8X7IYQyQanK+H+y2M34SqQr
	 i611oM5PKs/ueXVl4XGuGjWj7y7Kux8vLC/9iJHIgx4cD8gl2qLEyoXBsWkZvl5BaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
	b=QMi4dylhiAcT8rPCM7FNvIAUbA5Hi/Bv71J93FYRnLFMYEAZ9UuVC/BAw1PqfcDY9yuo
	 X/Mclh6GjkrrfTWRFBsYKJEBFrXC8J6pYWnc0IrapccUUook8Na/ZsanKqNRoPT8EwtUH
	 M0XAUlnoz9L7F5aPy/7R44rX0WZ+qdM3hH+bvrDYQbQQjV9WxEo4uABT2Q8138TZiejgg
	 Ap8b/2h+qt99XvUEX9iqDPzkUYTnTh78Ca57+l1ZjoXj3VuGk7TS8PB5grdon8BtzU/5a
	 2p7vkxpQy5O5RWuuwo9B16lPNzKBkbB6kfIuXudWT+EEOaDacYZKc+q3adMYCOyKfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CCqUmjX8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADDF60A2612
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADDF60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CCqUmjX8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so4148615e9.2
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 00:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373478; x=1796978278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
        b=CCqUmjX8rBN79NvnsMIYFPtw8wlMfsA6j8iydaz6tnBLABv+3Ea2oSG5yup0VUoFOr
         bHYnP7lmoVKAjFwiI/77ZcuOsCqrg5u4bmvObpbgOeell6WJ8pPom+q0PIwk/m6vOh5z
         0sFKw//KASM9f4bhAnlvefR/AmttQKKGx4T1d3K/UOcy+g0dDjj2gLCzIiO7cg/eHoyC
         O4ll5ENmCCbPgvvbGHlDoLTNLDdbahvzgEn4fQzXaDhz5kbAq9FObttRrPjnRWm9DL09
         gjeM8hwNvoLlNEplymGShNDn4ufnEfueI+OFKXuTdd2/eHTFX2V7OFNFWEJkECaQEFOW
         m+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373478; x=1796978278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
        b=Lq0mV6/c3pljnma29jYp7FsAUV8lsRZn9HOtd+geubiA5LB/6k0/FClkV5AHKUxtcn
         FsGkQvQd0V3/J1PSQJZqScm27RlOy7s1CpP24uEqughDoI1YYN5EljVGWG89BwivTUoc
         z8CQG9g7gudasE2ssqQw7qdaiT0t2zKAMukF3hC//wZC/nMWpVi9nQlZb/hMfkrTS780
         SnsDbo6CbhrrMnhtNR4dEgicSIU/10ve7qiBxVUTEfWFNhbDqsSlPI2WTuLjk/YdycEU
         APZocyStJti1XyZTLwOE/SdRJ5Y6OBKRTSA2sLmYbVdzCdp5ggkKM5Ihaw6S1BjUzd2E
         UlDQ==
X-Forwarded-Encrypted: i=1; AL+hErEi2JV3seFRQ/NzskH6e+89mnVX8JRVQR7ZJhizK08Ic9LeZgwH5hIAXbc9l5Z3c5xpigMsy06EdaB/cPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xxiwL1OBGbBaA5EqZFfcT3DrAmSMKXBmIpA6Suy/g1kmt6++H
	e/yMG+ecXMMiY72HqW+9MHrsli+T1o4qmsAko3uvU/Th6rQA6yh8USE6yfbKguI7T9k=
X-Gm-Gg: AZFdTZfQl8SZCFLgpew0/n5twR25vUtUDZFwKt/VU5+4HCguHXqRMa2p8hU43GiKDhB
	Jcd7qJFjrw1Ying9Ssz4horoTvc+XALM7fEn8ZbAM9TLU3G2B7M16+rsWd8h2YUzdaLJ7iJLVKJ
	1lZmPGbZOOvGvH884MtZLCf/Fwo0XLsXKi7hQmS3gP4uPt+4cT2WQl+gD5hBWP/BhOs4ZKBIoOj
	rKzgefvNIbNrFkWfTm5NUsSikjhtEGbHQnef55X/nyrLaNaG+XW2x4/2d9MJKVBBEISUZftOFh7
	EMttrU8+SEQNiY2nZdQg4d139UYIgStBbTA+bP/E/QjnFwtDPzDGG1Hr1n2QMOQ43aQEw62Vzsn
	X+vniDownjcq7YFoonVJVNktDLvcUQDmsmXWW3mrrtNwFJZxH+Ra8viN5PqYIbJ00LC/0DCRlYd
	z2PlOnrxTL1/5CJY70zjvAx2Kih+yFZ6VpTi8ep/tJ/xCVkP0AHTaCnkbogFtaqkCsdEUS6WTPv
	DYcoWrbSgfv7emsYHOCAiy0MrW5AZKthQwozk676O5Jt8pZEYn2KuBaNgy2fWQPeuFvET1ovgrM
	uGvq2A87ZGMgfjqN/K/Hl96+V5Kg/R3gzdmKXed8
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr18559075e9.20.1796373477704;
        Fri, 04 Dec 2026 00:37:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm132608255e9.1.2026.12.04.00.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:57 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:40 +0300
Subject: [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset in
 a debug message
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
Message-Id: <20261204-crypto_trivial-v1-4-9e0865f6d9ff@pereq.eu>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
In-Reply-To: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This debug message prints the wrong offset:

Old: PKCS7: Cert began with tag 04 at 259674912
New: PKCS7: Cert began with tag 04 at 52

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..c5dd638a50fe 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 
 	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
 		pr_debug("Cert began with tag %02x at %lu\n",
-			 tag, (unsigned long)ctx - ctx->data);
+			 tag, (unsigned long)value - ctx->data);
 		return -EBADMSG;
 	}
 

-- 
2.53.0

