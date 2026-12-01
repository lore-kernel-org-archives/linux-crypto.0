Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113367;
	b=E8zds5h31e+le5ekMGVoOhvEhcE8dkHGfbs7g2uN8Tks7IxBkpRV2PVPLNuqEZ76yCnN
	 b2Q65UvzvWHBNQSkfTuY3xsCppvXpsqEb8EA6Nr8QixAxeDmQQyRE42WndgWR5gXScpeL
	 gD5YAdS/CN4QsQ8/L8J7guGQ/T1ECjW0p+QE0pkzZKFAdCQjk+llinAKKohtwh0FRlbRt
	 3nTPRzPSUd92apO6AZ9NxHbeOGPz2FFuFhhJ2WSFEduA/jJ0JE11ZbvJvqaTy2qfQqhkr
	 mSSUSN/s4AfEvaDKu64L9+IjIvwced7s06m7XUf4InVqRqdE/XQC1PeovkMKO9dznLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
	b=goczIWJ7WMx3RsRSurBLjQCOlwy2uE2W9Y7wSYs+Dk9D//wocjztSDIiEHEYBCtdjcAI
	 uOd5SctrLisZGiSje9+Jep1RQ5CV7z3Q4dRMSToaTDKh0xikBi0hGGZYqiXoli7+nruII
	 WJcD3mozXUXEPhZD16EOWKKhD4+LdLUfl8Cr+JGf/oRBmUbHmszd8mxgCnt6OXl0ul6wl
	 T6Vf++YD0UPvHpRyV9IEX3e0MMISIwqk+nT1c9Do29KMB1dHicASbOBoSIolrLR0GS8Wv
	 k2fzacBc2Z09Ad9xwf8lXoi5l+6CLzSF83XWzZxTGhd1S0g08Dlj47whrwzGh8GQZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD4A606A329
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so117786865e9.2
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113365; x=1796718165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=hHGyZM9sok8/SwEeNHrDh8kjRlkOVRrcu+iTd93OQeJ4Ni4Tk0VxuqfO1mX1/HlWUJ
         OZHIlun5tTw7tU3Kuvzyu3h0KhWdrS2bxnu6gwiokSQ/krwQgOayHLiFtr8T4DvwC6JM
         c+8CI9XeZ8wiwZqC47acm8lajCROnMq5IlZpMc64IqYyz4KKR8AUo0OTdU8RMPDkHKQX
         ZtvihtkORnhsstFa5PEaP+itJAKVIo5tTVCwrEGeS660/j1k25HvwYXU2YO8EVYd3kGb
         tpcf3zw0oPLPj3mb4lKSIYNpZemgJ0viFxb2hEal0UOU4u3FXnbynqs6rXh9uXxur4Hv
         Io0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113365; x=1796718165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=0+b2HBx7JKj1ARQOJ5V/nC/O0ox2p+l8NS6DKDEufDNKgRCn5C6LER+gMPbe0JqIq7
         +KEpEAF56RPmAcl53Dx0ug56fTXjg3ESUGFWWJLLmMFvJOLtUBsprDV/tD/3aqYWuFS9
         V1DN5kAdABFR0OZJwZkJs2gsQZK1rwzcPwnsMVY3mRZDrmBz1uHKuOFqAz3Uul81deSu
         wjwCLT18jMtTVhmrqSzkYwJQMF6cYS9WIiN2/Lf5CFH2hdYbqYklZ8MqGfkFD5vINIyU
         Ux3AEND/91kbPryiYzhSKrkNhnrfCDDpITbk/lk2+HkLB4fU9XUAst5Lm7jCblE82+uz
         xbaA==
X-Forwarded-Encrypted: i=1; AL+hErHlqvXDPFDyNsC+gESjYskGyqj1ntJf4NKcCg5jWOMkcjsfTlWUP1QaP4dlwWGSXsEukkj0IBLlFTWtCtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZPZ53OVTfvGjTrxTcO/XpmBSkvjaNkkFmZYklbyHyImngNFyC
	25a30SxeVJSoXBT+bwJa3m0qCYF0NnUZi8vJ0sGrbELFROE79q2tc4dG76HlpgTJYjE=
X-Gm-Gg: AZFdTZffHYL9/Ggp7MUOLZB2wtShV4OrLNNQAzhft/TDIeXuiHVDppBt0i9KxNHtAAA
	rKTaO7y8XEXibEF3MPbEj1VgEegVWg3SNAfJifixAKG0WDfymU0jO3r+ycj96pd2ctOwEMnr5LX
	Lx85cBmKjKRwIF1/3l3QTWJ2ZuIlm1COpwcs0/t5WWGZRegwO1WdAUWBi4QrnXNMFTW1Vw0T0vR
	xsPeAdzrARBMb8gEgsU+rPnhgkrYWkbq8nlXImOBnZklj7pRgoN/Ik7JxS6tNAzwfoAYr/8BTEN
	C7Pxz/Ebvf44bNnph4UvAwpcMdON6SFiaJM9NL2KZPLFPjbm1VwXUyOjF35AwWeWveeHNF0Hrcv
	01LrGEZCjTJYaRBKKSddONGN8NzKuJEu4HNv+1OnM5wlXxzjtRLlpa8DEtgbjz4znsNImct9C15
	T5mQoWE4B4D/HKVNtj2RtkHAfpx54cTyCl6kAyOIIi3TdOnEDo3v1p6MvXrFS3Y2kpEYO6Ie4+y
	lB9NCYxD9m23FAuR1oDvG2TOhOqodD3joizEhMoyrbQA7RG5SPbiCC0odlh1XgZp7f3vOwvkXdG
	cPAa8te/3TLFdfzzVvkA
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr754817035e9.10.1796113365376;
        Tue, 01 Dec 2026 00:22:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm917698975e9.9.2026.12.01.00.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:44 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:29 +0300
Subject: [PATCH 3/5] pkcs7: Clear the ->verified flag before checking trust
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
Message-Id: <20261201-pkcs7-v1-3-ace9edcd1a53@pereq.eu>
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

The pkcs7_validate_trust() function can be called multiple times.  In
particular we call it with the .blacklist keyring and then again with
the trusted keyring.  The ->verified flag should always be reset to false
at the start so we don't re-use the value from the previous call.

This doesn't affect anything after my previous fixes are applied but it's
obviously the correct thing to do.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 7f8b80c8488a..82ff3d2bb4ac 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -168,8 +168,10 @@ int pkcs7_validate_trust(struct pkcs7_message *pkcs7,
 	int cached_ret = -ENOKEY;
 	int ret;
 
-	for (p = pkcs7->certs; p; p = p->next)
+	for (p = pkcs7->certs; p; p = p->next) {
 		p->seen = false;
+		p->verified = false;
+	}
 
 	for (sinfo = pkcs7->signed_infos; sinfo; sinfo = sinfo->next) {
 		ret = pkcs7_validate_trust_one(pkcs7, sinfo, trust_keyring);

-- 
2.53.0

