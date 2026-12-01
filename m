Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113361;
	b=MhqoSc375zgn7TIHR3kmJNCp170v1GTEJKf0rhLPZwdReT/rZD16wfoJFRkGyZz3tYGH
	 +3/HhCPkvibWKgbdCp3Mqn82l0wLiuB72BdIJ7qFre2jhULw184h/qFHsS9B8GAJSRiih
	 TCQrqiiNzKqRgVHzO/mvFXH4yycBRNNCjdpri2KiHwtwMBpQAxMR5ebJqzK0mVrpP/YdW
	 tYTBUBrK7Nu3Em340+gto+/URu/cF3JD4Kn97W9labBGbY4dPw2KeGG21FpOI1yL24IPq
	 s/dwypyOng/7ACbAgpZPCsaEqjREaiZB5iQw51PfSrJkxU5XTQPObPoD8H4SHuepaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
	b=hh1VfZ2TIxgCixlAhKaT85c97hXGsdiiHa8C/UWEwko5graqF1DeWR7poMjL63/4u2s3
	 uAfWk+BejJH9SRyWwhr9EUtNVahWrR6vWzn3iTFDhKiVK+ZE9atJO7FFCFeImQ9NHnjtS
	 0xd1QDJQlonD+Kmy/gCBAjI8XQt/zuu42io9TfrDwT58lLMGIKWI7fBIfKVJqu61ZJK/T
	 p8O14Oj6G/Y56h0ZxKaU1J34lAmrKf54l31vj0hlrvHiBmiDm3ZTzVr4cJsNy0xZM5iji
	 WcG/DQaBrwo3mEBiBtDcDtm1hY1H9R4dhtiEYrHJEYmA2DHoUjbvzt2imVK86NFbetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4C9606A320
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FWyJBUCz
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so67286155e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113360; x=1796718160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=FWyJBUCzLp3uZq7IfewA+j7g22e6N8RxXk0kT7iC4bOeTAvKDn8pIhPdfnVqFVL+Y4
         JihROhWdQ8oEY201tzc7XRmP2SFAJZy4zHBORCXbEzqK+LKI07Gien73h/aaW1slwRpq
         6FR83hUBySOscvx2kuXi+Z8D+RMsGq+ho7LYolchLbneUxzzpEviYLtQ6mUI/6hniRFw
         gRbLPgG+i4egRcXbNbmtVomFC6dy2CZT91ecjISi0nAyJzMwSy8KNpa9i5gFzTdxprtm
         gsjuxuFmHecK7nj30w8hfb0tT+QOcdbZflkV0o1QYC/G/7ptv8cqrsoymH6m3AakCW9R
         OgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113360; x=1796718160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9Xhs+HNFlqpnrBXh3/paOqQnMrVHCZgywkOuDpe5d0=;
        b=wFWVH3+SDkAUDR0gbjlutFImN6lwscGD3Ee7nYpD/3wkIQuk2cb8p7COhiA2YHmfkU
         QW7bA+YWePqVa0V142rBJx4lXS59Iv9vCtk50c0h/kMFCDrxxuyAy752g4Zpw4GUV1rR
         CCmldYjhKH3bloOCspQVsrJfHv6jaXl4so+6H3XqSCpZCep6e6nXKIcV4ctRPTkESQ7d
         BLjtRrOhkTpZCu3B8ANn8A6gyb3iCM2Y0wcBG8SQqY/161MEVB/yzv/oQhE4AUgwVDFc
         y+arMD1dhZr8BEfiZrPhyRppBrYNAu9WesbK2KWLwof3Af5LZ3kxWsrb93nPB5kj8A/r
         01TQ==
X-Forwarded-Encrypted: i=1; AL+hErEbvjxqHyY2W4lhaJ8D2xM7M2Ty9i5aP09I3ASo1q7saTiRHMbErBr1BiinPK0zDoP0PgHZqSK7gBtrxTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VGmt197cQz8kfm1Q1iIVbxpv+A80D9KzPqWcr5I75jCuppcW9
	gigib4V2h6DNWcAtCWjTwvojo2oGISTL5mkt8wiyXwnebW9HKBXOsp6o9F0CcXeypqg=
X-Gm-Gg: AZFdTZeMc/zHRQPihhqRQrs332Rzxq3UdTbbxWCdZAaqVg+FrMV30sUr+8pB3zdMb0E
	tQ7BsCf3IdrPwuU/kVxl5VOHjfdudBC4mI31hv7i2y7niN837UuASmp+RFX/K0OS+ZuPskvzM4b
	9adEPmi5Cc7G51jwM6Jabr5n3VXCxfyr9kWmizmcQNsiDQLwi+8P1H7f1Q0WPO9r1jeQggal0+M
	b8A3fFJnDT68L85nDrshD8ElNurr5bDnbJ2wbtl3MtmXS21ajPQkqg48B3c36jR9WV3mCL6+BEo
	5CxwaW4aB5QHBPtf/VMSR4NG1otuCQC1Z/+Orf93iiRAmSoF1gVnaWbXZkLVkAsM7NDOGZv0li7
	QxQ8hm6UEgqmJovusHTQTLTB4G3rkTIvXPv7B2gijngPUuYxjK/w/PjAt9EkX8u0ZkV9cJrhG1s
	5zcKU8OqRryaTBm22+HmcZuUzUiV5mMn0DCirjV7XKZrlSfCxYffAvs0ZVSj4ByuwPHDrlFeRbe
	8/JfwV2NaHUfWGdLFsNd+fZIn/j2NXMfRbuRhdAS4QubfdYzGyPvjuavremXm+VPAbrscCSnThT
	WOHQFBBdNf5msY3HwCQ=
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr714257855e9.34.1796113359465;
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm959027125e9.1.2026.12.01.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:39 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:27 +0300
Subject: [PATCH 1/5] pkcs7: Don't trust a blacklisted certificate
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
Message-Id: <20261201-pkcs7-v1-1-ace9edcd1a53@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

If you have a signed module but the signature is blacklisted then it
shouldn't load unless you have a second valid signature.  The bug
here is that an attacker can load the module by adding a SignerInfo
that names a certificate which isn't in the message, with random bytes
as the signature.

The problem is that pkcs7_verify() checks for the blacklist but it
relies on pkcs7_validate_trust() to check if the nonsense signature
is valid.  But pkcs7_validate_trust() says that the blacklisted signature
is in the accepted list and accepts it.

Make pkcs7_validate_trust_one() reject a blacklisted SignerInfo.

Fixes: 03bb79315ddc ("PKCS#7: Handle blacklisted certificates")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 9a87c34ed173..7f8b80c8488a 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -30,6 +30,11 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
 
 	kenter(",%u,", sinfo->index);
 
+	if (sinfo->blacklisted) {
+		kleave(" = -ENOKEY [blacklisted]");
+		return -ENOKEY;
+	}
+
 	if (sinfo->unsupported_crypto) {
 		kleave(" = -ENOPKG [cached]");
 		return -ENOPKG;

-- 
2.53.0

