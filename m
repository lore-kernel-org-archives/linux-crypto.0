Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634820;
	b=j/ZTvu/WCoBVApJGVzL10jNoxDRSflFpxoSKOk0dVit7SvpW7gUj+/PvmTKVU3hWjBgM
	 QdQa+snJlpIWrczlUYNklAxCzzSmUXFjdjdoswfeGDNiuOryRFcj+EPDkdZ85kdBLsfR1
	 Kw3UJtVn83GJfC+1VNIPg8OAm70rUxjs2lSnh/w+J5c0QS3aVy/BtooX1gx8KkSFam4dT
	 4S/JNeBZZ8awRaIzNixRD6E8mi9NyxofeTBDVYv5OYan18HKnOq+4XPDCCrNwBl/NblrJ
	 0UtNsAzrZrcaIeFSPHJ4v8nwuiKd/kZI29JwDB5dJQ1/QZr84VcWdEX2Cb7ewFDGRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=;
	b=3i21Qf9pdI918n96sdoURhAX8Y8NOd4ZwetWABAo20J7GhfoMuDn9Ke0J7jgpPYwxWx9
	 gk35HitS5uOxP5+TI8v01pg2X98QHNq9Vu6Ko5hyrLf6nJ1p74yyMgAZqfKs2uwxyes0S
	 83hHcK8ubNk2n2AsS9XypNeadZRkTGnxgkCBsKyAC3AxtDCRodH5heMFc3HO4y/hfoSnd
	 UikQAN4fEFSBns6iPDd8fcwg/uk/HbdXgg49enWXqHmMw9aid3OA3BAc+xHU0K2R/jfTZ
	 eY9pADRy4tUmpX3iw6Ds3C9Flor3eDPcEfmiEhLANWUs+zzKxuFrPmybugaOC04P0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Bh2ODkiw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895ED606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 12:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Bh2ODkiw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so9478555e9.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 04:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798634818; x=1799239618; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=;
        b=Bh2ODkiwXh2U2psekXVc22roZLyHTrjMGrV4Fk0Tkdd9XlRlVros0v48qAUHWkSkoh
         B5YssxYKiiOXL5jCl3atGkqgzd/S2ZyICGZ+r+1CgadA1UHr/0DfDtuzfxUaHrxepmYD
         4KFoSoAgR4MupBw0n4rakpFfo4fI1XOnol0k2Adxf+q9S28+sAcLljNUeP11+NtUTTd3
         RV6Wv342Ed3R8K57VrbZQDNRLrHbwMyLzcbXUH5DWMRonzKwUvOVWjB8NAVVHiZa8BZr
         xLaKGDw3kQ/Uj2QuujIoomQFVylU9aGetUkeOBK1xecmmYhatGxtpnoYMIJk4s2Gjsnz
         /YhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634818; x=1799239618;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=;
        b=DOeEhTaSS04YCCJ6SsTLafWaPZ8dTSHeEuPa6t647zNG6i3THxSBu0x/pGZjB1x2xL
         G4Dpss7ZfG34pT5evxXey/Tb0ZxLt7eT9vHihC2CcaccyRLG4DLmGpbVmf+Auu9+AJDh
         n3BiKvqrcyS8qKTHhvQj5XeCOvd9ZBff9b774dYMNxaX9/7uLyS7czRbnXNVigkxFSPl
         VV1Cj7YGSA8CdciXVfje3yRISkRZrKtwMh6w958rY43l9xU04hYimxv+eSbw5dzT/43H
         /REeRpgZprwmF5E7LyduEBb96rm4YrZH7ZZtUP4DyALecYLgMEhYM6PcRlsR5nCjxKmg
         RKzw==
X-Forwarded-Encrypted: i=1; AL+hErENLbd+QqwsnvXtQU9s8UNak82l9YLk+9o1z0eXpJBO4WmAyZzWLAgFQuzMNGuUkfp3SEd44x2b07n4P4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiJTuuCkKyVmylc4DP4lxoBwO2EZ+iMzGic+K4Exa+z9b7cwcP
	C8yAlJ6vdUy9/VMt1VDT9955L44YFPBgjUNAF2ygDxY9M6tZ1McQImH/UnjXbm7cgHM=
X-Gm-Gg: AZFdTZfYoVMrWyX2/dw5krsw6Byj2Rddb9c+hUKdrrYK+yCroT4WJOHsKDl28KjbFsm
	an3UxsaUbhbkfSnrrR7tKlzQAqU6BFCTPriSKyGo0+ftc0oO/pWITjy2V3hkkDKUuEZjq2qZoXU
	nD4katOFiCmsvL00xIXRFW1xqG9RmaK0P/YcV62da8BjQjwjOyveP87U+VDS+xmclj/hvKM279V
	T07pLXxKk0FacH7xJh4NMn1UbUJZGiRwQxmpjE5DqR5/z2KO6MGy7vWi2nBL71r5orT5mwOf2FQ
	2zL3aaOiBziTSeIJqaUGea3mEYz7nARgJkSyEdRYKRppqnFzuiBjsXNJI1nfwABRHQ7Tb1MEAPP
	3pMzzHJ3Pfmyt0HHm74PHueQkWCt6a8Pwj/7NpuFilV4lk0i5189Vg56wiV9+jyUSGlX/EqqD2a
	Cxy7GUlO2+i3TnQ0UF6ywqNB/pB8ShKFJaYdadI17dKXXhto/55DKB6EfyHvVQA15wgRdERhuDl
	R+21p9LHy73kO9oHXqkpj0s2aMVJGOz9V9rDUOOMIqT+d/HKCK423PqRj8XrH/wmqupsv6Z3UeD
	Xf9uQs1KKm/sxy+ZWx+kKR2VhYW4jNAE300V2cQi
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr449330855e9.12.1798634818500;
        Wed, 30 Dec 2026 04:46:58 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm875895415e9.0.2026.12.30.04.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:46:57 -0800 (PST)
Date: Wed, 30 Dec 2026 15:46:54 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Linus Walleij <linusw@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>, Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-arm-kernel@lists.infradead.org, linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: ixp4xx - fix error code in init_ixp_crypto()
Message-ID: <azT9PqoZ-CTogt7f@stanley.mountain>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On the device tree path, "ret" is set to zero by the successful calls
to of_parse_phandle_with_fixed_args().  So if npe_request() fails then
the function returns success.  Return -ENODEV instead.

Fixes: 76f24b4f46b8 ("crypto: ixp4xx - Add device tree support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c b/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
index 6af50a01c96f2..75587cb174706 100644
--- a/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
+++ b/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
@@ -502,7 +502,7 @@ static int init_ixp_crypto(struct device *dev)
 
 	npe_c = npe_request(npe_id);
 	if (!npe_c)
-		return ret;
+		return -ENODEV;
 
 	if (!npe_running(npe_c)) {
 		ret = npe_load_firmware(npe_c, npe_name(npe_c), dev);
-- 
2.55.0

