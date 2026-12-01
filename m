Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113374;
	b=myzR0FZDRf1Q1eFc1bTH/XA22C3Dp1crNF2mWM/SYG6OI7KhWPS6irY5T6NUR8YjHWk1
	 M4m8VUc1gfIphebzdVz0ed785ku6TqroCgAH5/XDlGLA+ZgYP8gBuz5HUohVwfv4lCSwE
	 jTZmMbysQj/m4P+DH4WMY+QrzmDxGwU6Nt2Y3WKFusisBzreSTsXPTUkb4fxejwRtuMgk
	 tVplL2GRD6sMVSAI0PQkt4DNKnhHIZOdwPs0yPpFmwsNFcgkUCyowK3PvZzgVvkIVzDbm
	 43XIHv1KBtvEAaRsS15EXkGy96B+ZNb7TwN4ff+LPXSGpdMwJMDxBMAhQTeW/L19NAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
	b=qJaGfVrH8CoVGOTF673jHEu8Qqwa/2qCQAzOnoZSetW2vBqyQYIRM76CMalbllCN8M/k
	 8CLj4iNkYDHoUdexSFtn8cYPbgiAb7mb+a6UeNQ1UQwg8JiHsen4vFxoYc/jM3zxKi7CZ
	 +KVjjCAugwcJP2yONz/+0+nhQE658eHagEI/eg5JFUKfpjgm0CrjgHO6qz1/pGT397n1N
	 BNS4HPbKyoFy7mcqixHZHf43mNi7miL/xiSaCoexZpqNbjoIo0XysmJLYs6x7vtLHbhZO
	 /fUpvmdnjGLtCIlwBpmyqMlCxCerwyXtRkPM/cHf22tKpCYM26Az5En5a+q9jiwEZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Aqkm1aLb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26AF606A680
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26AF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Aqkm1aLb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so10275121f8f.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113372; x=1796718172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
        b=Aqkm1aLbtbdxUaGKjpZDHmsxW6sRA2NlMkK65dIx+6MWm6zShaegnv1cqTMg40rPOL
         M2CvobrzMH+Ji1ChSsdNpNiFb1O+X+f3PxC8HDPcPHKW3iC13Gj5vNBh4qLFHGMl+PzQ
         7zEeleQ/RKAtZwu2i/fQkE7cIURtodYqPLX5hwkYy92HUumBiUo8F6sEOuvd/AeYF6Go
         FSzD4UuaxFfPH1AtsoM3eUm2PyWlHLHglYnp1i8sXKFcem/at/42ayQ1Uvrd0bBKDLiq
         uafBRc7chDVqAA5qcgfcJyy+1i6fGsKRSoBTMjNjM+NzpGcI0nB2A++AUPO+6eD6kiHT
         sDYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113372; x=1796718172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
        b=tKbQHmcMg5D3MqFr+1VrAfPbQHlhN2ziNMEtgpvEMiA8XON3jUOegTzBXbslBYfgBZ
         KVSXf41MAQrOwMztOjVt1uTkx9/liAIjFwmcYZZLFHpdvdFkFFNL9rrSCaWRwVyaQ9Tp
         or/1jIZyowTpwN7h0D0nZnBqZ4o0cfN2RKOC6VGBQZqMl3zuSdEBJ+i5XGj1zB9RlV0q
         c3yCd9TS24uk/x6d07YmIgTYBtE2g9h79l6PdOhnB+dLLiiMqTPUG5mdD4IhWyBscVY3
         zIqKlHKMfMr+ICBsqobgyKGhvTWsqDfZf7KQ4nmliL2t0VY1k5Ljqzrv2Yux36ojYSNg
         KY+A==
X-Forwarded-Encrypted: i=1; AL+hErECqv3ThTqMWjZzixrN8zl3yFds9AXVAYikbwmvD67fFk1kc4UV+k2JQfqmArRRORGXLtQMnM5SxQqzJVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KOCxC42P9qCmqciZla2g53FANaEuAjaSevqavWTD4gpydaYKO
	8kM79Uhinwb62sGI+fxX3/sHUdEQTM6siQAJTHvbBBxaM5w3ga20rmQFYL5MW912wRE=
X-Gm-Gg: AZFdTZfTfSBl1gy5b4I2CszmjUEHT648Caq52glMki67Xm+XG5OdnirHHcgaujGcGvV
	7rqXi2w4XXhwz5eumDEF02swiv9LGyNKm1be/Wk0rKERq4gEWyHJm56tjL1uTqgyd+fCdG+Aoll
	/YPjqXuy1uQseg/PMa2FkQRHGbCIvE6JOxCh/s1GML2zHXiW38GKq0Jv6Sa00ERPwygTU2hBKEi
	kR6Z9FDHEZWTKzQb8sYDDYEQLVQftmXLds3crv9szn7enEgipkTCG4SLaYx3WiG8qd94+mxd9D3
	HRbcHTPnOm1gLmAxx5Q5MLPvQTofCaVTli3CA3puAMYLdN2YWJsP9iJdw2BvEZ4SzLzICBSaTQg
	4tKjYnQKRcDUIj1Jm70aBySvlf2LxJ92FFIouuDqNmrwwUq+PrabfZK+OPRdZsZbVjY3Yw7tJf5
	c19GrO6UPm3XbNq0LF6PPIHWZArObMXJLz4h3fkN+f6xaGF70QH9qsY9VXbNUXWmWHBDI0jqB+2
	QVWO/Fsbh6tnu1zu+i4nTq+f8yZSNOZeVoCyS48vvCvufJtCyTj22lhAQOwpT13eqn0Wagc5Nqc
	KCDoYWBvwOutHjBAaXU=
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr726682115e9.8.1796113371999;
        Tue, 01 Dec 2026 00:22:51 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm606230385e9.0.2026.12.01.00.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:51 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:31 +0300
Subject: [PATCH 5/5] pkcs7: Fix support for subjectKeyIdentifier signers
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
Message-Id: <20261201-pkcs7-v1-5-ace9edcd1a53@pereq.eu>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Woodhouse <dwmw2@infradead.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

A version 3 SignerInfo names its signer's certificate by
subjectKeyIdentifier (the ->skid) instead of by issuer and serial number,
but pkcs7_find_key() only checks the ->id.

If the key is in the trusted key ring then the /* As a last resort, see
if we have a trusted public key that matches the signed info directly. */
fallback code in pkcs7_validate_trust_one() will find the correct key.
But intermediate keys are rejected.

Compare the identifier with x509->skid as well.

Fixes: 60d65cacd7c2 ("PKCS#7: Support CMS messages also [RFC5652]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_verify.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
index 474e2c1ae21b..dc9b69478a52 100644
--- a/crypto/asymmetric_keys/pkcs7_verify.c
+++ b/crypto/asymmetric_keys/pkcs7_verify.c
@@ -187,7 +187,8 @@ static int pkcs7_find_key(struct pkcs7_message *pkcs7,
 		 * PKCS#7 message - but I can't be 100% sure of that.  It's
 		 * possible this will need element-by-element comparison.
 		 */
-		if (!asymmetric_key_id_same(x509->id, sinfo->sig->auth_ids[0]))
+		if (!asymmetric_key_id_same(x509->id, sinfo->sig->auth_ids[0]) &&
+		    !asymmetric_key_id_same(x509->skid, sinfo->sig->auth_ids[0]))
 			continue;
 		pr_devel("Sig %u: Found cert serial match X.509[%u]\n",
 			 sinfo->index, certix);

-- 
2.53.0

