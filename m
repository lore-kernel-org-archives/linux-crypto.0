Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113371;
	b=Gh1Rom+eeyRDtmo98tWhRjMZBRcOoWxHU9wMCLYRbZf9q7TU04DvN/i3qfgHJ6GOak0A
	 x0x67JtSsMwC67bVUz7RWdRydYnJnscPeSzttmEFVgIPUkaJTRHIJwvk8cyvw9by8BoSg
	 hbaNRLN3SW69GEpK3IzSVa0h/3fY6mBsG/tbwY1Gmc4WG6syBrVAYWoVyz4TH6OvHoBZq
	 5nVNb8kHSD+eodGWdp8lVjMV1oINaMzgkGiQ5iqTVVoPhDvxIHgSzotJ6k50sOAikVTkq
	 f5cjREEpRI8vetom0WFzeOD7PvH8c9YNa3NyfTgyUT0n2enQBuvji3rPESqHytDADFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
	b=Xu7ilP3ZaD8cFVv/bMYdsJNQGB5d5ETJoR2tcZtaeMWA070z+xcgZb9RG6eBRZLZYNvX
	 T9qznKzwtxwOYyWYZVZLKzgb8GOD2hQsP7fKWnuU8cFZYXvgXcUS/lGDr8Sj/uAIHZKCP
	 T7a35RbZldHmSJfOa221hscsDr1PozlPSQivv7VRIQw0BEPkq+PZ855M8HcptD7vO2qIA
	 SQV3MVQE1iKNle/TUUyReJumAKyYqM+vnsKdLqTridzjDC+vYlHHMYhyT2cpKERQ8fTmB
	 giQUPvK5BkaAh9tuuVNfHD7tszy58kpkLfq8gg7QmW3y/PC4LW5VtGdh/4rL8Y0dicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GjPlGE1a;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9F6606A325
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9F6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GjPlGE1a
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso81817775e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113368; x=1796718168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
        b=GjPlGE1aFb3p3z4CjuzMrN/qOn9xVeWAvX2nO7Zc2icD+EJ5MOt5/mI1symGk+DVJf
         PKXgwXStKMPA7VN0H3jjNNr1HNNoCYjMOf4iJlIQ4PUaezU/IAVbW0Ubeivq+CoLaQL+
         EMFkiSfK+utgzyZ37IE83XCaXSAvFri5+lLrdDbZP1kS+SEJT7xJ9BgzNPyrtFd+Ax67
         FBNOmkaAXt8O6XpWmG1jtusZfebROLmggY9KfjUfjNKM6J5w5WElq7QVssGHptsqQrR6
         qhEZlIcvC10jdvcfRVfxJMqh1TUKBAZMDfBTUELOnPjoQDGasVG26t+VolL68f6kGWVL
         Ixbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113368; x=1796718168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4/YT3ZSrhVG9TY9KS4/Jb7GseVU4QOh/Eg7I9Jd6wE=;
        b=EvhP8iZoyI8FpVG7GTSpT+5VsWS8K6RWQuBRgTe0R0hbBwwHj2tOexH2c4JSSpYd/f
         hXPuCLQtEWKUIcyCBbzADLKSSld1o/RmEgCMT+1d3bnMibUOEs0eX4295R35f8v2pUVj
         Q3XGmA3psX/rhpT7fq+pRw86x1HWeaRK7qTl++mk1WrU6048P76aRtX8O7w36gocDxdF
         DN1ABfL10jTiFAs4Xa78Wb2ugJD7yAzzkrn8FlxjkCNW5i71Rzs1yXlSi8lMhU6DQ97O
         UbFmb8fklTz1Kwh+B2IN0GAtXEbXDBfOzUxwuca2blB9sGxPl7Vmzy5J8U6mXteFFfEk
         e9ng==
X-Forwarded-Encrypted: i=1; AL+hErHqraq951iGCc/SH7Kz5qCL5N+46ikaFB+YC4AMTv/y7wzqAqig1+jTM3cAg1JbWAs2/z8FkWLgHj5zXUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6C0ghk5bntVMX78UAXTiDuBHjsNN3ywNBJhlecRmJvNXiMxlT
	iTdWENnmLZckZmFNDSs99HJf4dheuazcTtDoq/xIlsyl/CPqCBmWvPbx8P1zn0pn/fnAygwHHGO
	eSzc1p0lC7g==
X-Gm-Gg: AZFdTZdZE+m5tauvYy8/wOYYFksQ5Gv3edfU4Y1hJ2BKjnwHwvh0LGvrB5Jy3Kl0dDv
	ef++KHUcRRcC2+5khVlMPLxMQFv3GELQfKTQKq2WWRCWs33yFNseEyQmUWAV0vJyA/l4dgViF4H
	+pVIlzW1BGtHkuujgBdyson5eC5IC66+PfjP1/23w9NcMobA3HDugWU917iMlOYHGd04ZbA7/Ux
	xF727LD6eFjnpOftYE+oBaF9e9YkG9yoNopDjbC4HqepO4j6KpKo+VBNS/iZu2NxrmKD8VL3eiX
	JpSRPBF0KGSy+q8hIfPk5IWJYrBZaoogdnefaofHFKARrNYH4rb6hSqobR8FoOnrxyb9bLUa6NV
	BnRFneoaINXFMcNChBKoJm5s+OM5IM4kKk0udiOzJ4dblXc6V6Pia2XDVuga7IcC3eNEd8k0yJ6
	utmn2rhuks1cTMPCSy3sxQ6SkLAllTzod9AD9+oCVFKZXCxnur9txIX3st63Jcd+k+moU8T6Lqn
	6QhLzblNbH2OIbSiHeqZz5Gj0JgdqLdJmqfzO35qrc1ijwHgbcjD4bf/aEdPvdnSdhQ7WXAI1oM
	TUyVMAxN+ZAvVB69/0k=
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr763490845e9.35.1796113368266;
        Tue, 01 Dec 2026 00:22:48 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1226857265e9.6.2026.12.01.00.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:47 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:30 +0300
Subject: [PATCH 4/5] pkcs7: Reset the signer identifier fields and check
 them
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
Message-Id: <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>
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

This bug isn't very serious.

The SignerInfo can be either version 1 or version 3.  For version 1
we use ->raw_serial and ->raw_issuer.  For version 3 we use
->raw_skid.  The problem is that these fields are not cleared at the
start so we could accidentally use whatever was put there by the
previous caller.

Clear the fields in pkcs7_note_signerinfo_version(), which is called
at the start of each SignerInfo.  Add a check in pkcs7_note_signed_info()
to ensure that the fields are set correctly.

The malformed packets would eventually fail anyway so the impact of
this bug is minimal.  The difference is that now we return -EBADMSG
instead of -EINVAL or -EKEYREJECTED.

Fixes: 60d65cacd7c2 ("PKCS#7: Support CMS messages also [RFC5652]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..b95205ede202 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -400,6 +400,13 @@ int pkcs7_note_signerinfo_version(void *context, size_t hdrlen,
 	struct pkcs7_parse_context *ctx = context;
 	unsigned version;
 
+	ctx->raw_serial = NULL;
+	ctx->raw_serial_size = 0;
+	ctx->raw_issuer = NULL;
+	ctx->raw_issuer_size = 0;
+	ctx->raw_skid = NULL;
+	ctx->raw_skid_size = 0;
+
 	if (vlen != 1)
 		goto unsupported;
 
@@ -714,6 +721,13 @@ int pkcs7_note_signed_info(void *context, size_t hdrlen,
 		return -EBADMSG;
 	}
 
+	/* The sid must be of the form that the version calls for */
+	if (ctx->expect_skid ? !ctx->raw_skid_size :
+			       !ctx->raw_serial || !ctx->raw_issuer) {
+		pr_warn("SignerInfo sid does not match its version\n");
+		return -EBADMSG;
+	}
+
 	/* Generate cert issuer + serial number key ID */
 	if (!ctx->expect_skid) {
 		kid = asymmetric_key_generate_id(ctx->raw_serial,

-- 
2.53.0

