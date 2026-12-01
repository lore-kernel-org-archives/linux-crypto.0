Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113359;
	b=dahTKnUxU4Lp2h4iW8VwmEbhVho9HhVa5GOKB1A53joB4PNpyQ/MpOA8pIf5Ea1tjBoQ
	 s2mgB5hsBwzG1o59lfLvrJt4isYeB1JSCrxCnzNoC67f4oEKgTZIBAGZvkQeAdM3ZHQfx
	 6T7MnJxaxYrx1DvkgkWKuB3Vdx3xjwEFaLWbhFR+AiR73iOFX6cNL/B4Qpv2IUtec+lIa
	 2CRdpQZLnQngon8zNSOCyPpQ5ilGh/lKf1Q+gqGmBDVRDptYXbvbHyQhasolhOot2aH4P
	 2kqUgAFnLxcbFt7BozEJ4IuMJc8LqCNtJLGQXxiN1XSK0H/AoXEb1GN0b9Suux/p/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
	b=Jm8snot98bSgwRKrY2cCCWs/qWw89K8uOj2zoynFsID8DGFYmckkmqWXeCgfxL5mdzPG
	 czsNLVVXMNpTOjSNOhNmwoCdh0L3UB5tpnPV9CzuqevT7+cPDvMR3EW3AdISpfWfX3pVN
	 RF3PUsdnbXOsFZR7QHzaGFnC1QRCaDrMzCFYD483Qd+jQD8YyxLHVbXZdgq1jHCKS8Usk
	 +zs136VbsA3o9h7QQFAkbL7tnc+4n54V4/6jTqRgWwqDarfFCtBXtIIbY3ocaae3fPRQ+
	 denjlAn8aSC29oGzHjq6lRVLQ/8F2xSjMaNzOqA+1Q81S6d9QqKOCdqhZLNOylrp5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7061B606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7061B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so78453375e9.2
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113357; x=1796718157; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=RjWHXKUGeJ5FvAyrBu9W62iBYg5WFsO5zMFpRapBY0hSGnv9bzosdsJ1JJYG+R/6ZK
         VikWpxLnVIzajv3+WO7IzwkGYixHWpjtluO9WACH/9/BCJjIsjSCKeCSM5J9Hvavqzur
         fRTAcE7CuVgn8NL7HTbLgUTipDqTpBbLx5HyDTOAN3jL8WlQ7F0OLvI9bFJ224N7oyJb
         YfPfENupO0o+IgEZ+APjwagRBzC1tf0HCkG7NxgIWY9iNjlsMczVKt9l8h0mZGc00UPu
         41RV97aUvpQiBMz/Vd28juaxiTjrucDwFJBeBYoFWJ43G4IjBNYZ9JkmnlU4Bl+woyZW
         oR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113357; x=1796718157;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=ywDlJyIjsyuFmHyd5omdU2rnTwPQSwPkbRtyiiVCsKrPfZiYLL9FuKiE5sRJvOSDuk
         G/QxJdzWieq3LUVZf2vKUepZCNymHXBWT4Ci9HUNfkIs6tKx4/jxuaqqnycK/d1iZjLs
         w0CEQOh74AHpzECwghf0AkpOnHaDhjK4yPic1Q9wLoBaMwgBN7ZsYKfmud4GQdb31KVs
         kTqQqacVxrF18Ev8qM7x8kmNqwCtlW2Jot2Csv9b8aSwW5P/W0MUbPzsjhYh6hyQAsIZ
         2MCCyEPCJvS3JFHaL20HogqQVBXyjDnqNNmy2CCnjwWFB+qz2nFclik8bFbL8W+0DRQy
         J+fg==
X-Forwarded-Encrypted: i=1; AL+hErGuZ9S2BsjtM7VDcWI4J1ekP5nLYntl8rPsspfJ1UGFy+C4fx+RX+xcXIHz1PhDU4099qwt2dPoIWDfkTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PIBa2zcnrkH+qi5fIl2Qa2yTiSisyPgifDSqtOBJJvhp+5Lef
	9Ap48d2g+JHM5ffCtmDKqo8eS0G0of954ZHscwjGTrpG/J3iyBgKERHlDgnBpq708YI=
X-Gm-Gg: AZFdTZdfH+r1zVS/8cf2wEfLOTtm/kUGGKWD2w8ZPf/pDHb7sK/fnAFQYYsWKceiX0Y
	BomMvw+pIrsY9akQOwpCztSt/0RtLM7p/q585pYHvyLx39119mG/x0o9MshmuP7z8csw/gH8cI9
	Lwcqbfrz98gthc+xjAE8d/Xz1lUTrSpHRLdK4G0HeYY5gnXVIq0H8Y1f8AOYJhiUgvvx+bl0HXO
	zWgHu58a14OH616koOC7UtOfNAJ3JsZ0jwfqj+D5tFiQwxRl8xMz+yQdEwbM5HppU8x56bXgX4e
	VFPMIadGd3hZGEz0zILf1TsB2cTT+jadHM/X6nOI4z4i6gxE69VpsN82rrdpsgX5Y/vFY32wipA
	R9H8adu/NAtfHkFeG6aP2BHpF0xAA91ugQmFEk+5QkVHtdsNgslDthAw1p93lF4zahJ/KZFdyjM
	yg6OwGGaukMRfnlplhnvpwil9UHahA5KONw5GcmHIJwi3CTYye24/RKsKVS59a8WXg0or4BN9cd
	QXAd+HC57nBO4eg1fEkvkvc8sTv9av49gPIKXnazTXX5tqjLVcgM6mGnBIv9NX8gVQOi95VGqRf
	XO0LbXuGup6T+LSmDNHC1YgRwHKEvD6L5naNU/Gztw==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr689806765e9.33.1796113356580;
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1039322965e9.3.2026.12.01.00.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] pkcs7: Fix some certificate handling bugs
Date: Tue, 01 Dec 2026 11:22:26 +0300
Message-Id: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBBFryKzbiAZqJFeRVwkcdRpIZVMFSF49
 ya6fI//XwahxCTwajIk2ln4GwuYRwNhcXEmxWNhQI2tQW3U+gliFaLvnrbVk0UNZbsmmvi4Ov1
 ws2z+TeFXz3XhnZDyycWwVHVnqoTz/APrxUL2hgAAAA==
X-Change-ID: 20261201-pkcs7-22b85760f720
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

These bugs were found through our formal analysis work at Pereq.
I tested these my loading signed modules.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      pkcs7: Don't trust a blacklisted certificate
      certs: Fix error checking in is_key_on_revocation_list()
      pkcs7: Clear the ->verified flag before checking trust
      pkcs7: Reset the signer identifier fields and check them
      pkcs7: Fix support for subjectKeyIdentifier signers

 certs/blacklist.c                     |  2 ++
 crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
 crypto/asymmetric_keys/pkcs7_trust.c  |  9 ++++++++-
 crypto/asymmetric_keys/pkcs7_verify.c |  3 ++-
 4 files changed, 26 insertions(+), 2 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261201-pkcs7-22b85760f720

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

