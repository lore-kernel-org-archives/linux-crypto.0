Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981129;
	b=uXISpclfw1i1Bc1X7LUevEOSV54HiJcIj4iU4iat08e+qWDKemU/tfBnMP6wQGLYBm4O
	 gaB0GsGxmQ1RvHfBH50brETLyMPAOm9PHEBKVWl0Z7x+1icLdc4XbGO/RYe9yTDyrnWOR
	 2OdOOy4a8wZE33CeJ+o/3UmfZujVIyo9WrIsMbvabb1HrGWwgBvdk4DJlqAbtcDg3nBlD
	 8QChH/8+QrcPn9783TzjDp8oxiCDCLq+nQ96sHJBHoIjyKsD4jYLTqf913f9u3oIXgl92
	 IUJEUT9K2b1KbEk5BCqBJzbNcstz4T3tmC2vGmQSAlUSTjP2/jtsUReaTCRb5r9593w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
	b=5NJg6pCHN/2nrQGR722VyWy9I5GxdGq5/UewGMnZzFmCS60h3zmhSQfnuB5MurbvKjlY
	 Tl0pU4QT4MKKRUZQfaeu540hAUBrCfHU/ZvEQD3HnmQHQN8dJPbvt27vVKqASgxuGRR5H
	 majfRdotcjU0oXIo7mKSDQjQvjVSMTV1bUafzBI8RN6eOKp6NznSK+VJi9BIwhdqN262v
	 yAmnlKfGjkBm5OEAUU/fdV0xK9JgGT4npBwcNDf3VsG7OfApAWGNg0jkeYsd4yaoO9sWB
	 FSNWqh4swtAacEn4dV7c1xKYcpruHiOkEaM9ad+MtXIQv7RoErLt/OZrpjgVtyyEHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEQtpwbA;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC29C606A31C
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 19:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC29C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEQtpwbA
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so90566811fa.1
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 11:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981127; x=1796585927; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=kEQtpwbAxPIsqRdQH70DPQqai/zMaI5vAjgWXyIvgCInI7u+hwWg2QSCg4kbdFdJ0R
         PepZOR55BfF8jb4vU/Lwl3ij7LgC3Y+Py3ihI2HvwZgiCNa3F5uAkKecAJeN/fFVAqcr
         jHyb0syN8EedqbgpD9Z9ohmqW4GUrxIWY8/KK3onTv7zKgCsqjxnOeLRZ0GUFXjGdJd6
         s2uAFOQ5PWuw3KX+4P7Q6LYb3fB3T80kD4z7cbrqT5wX/r61N7fpN+fkyjNPrYczfJHu
         Tu2vEz8GMpx6FzXMsoQsi4lHT7zt/uDfrEQ6ho6xh3ShBfnvIqauuMfawBe55jMfdzON
         0T5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981127; x=1796585927;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=Davd33eV/vum+J+g1uTwcqxPME8XD9Oc7scaaaMgZKx3KUoS2gLQpFWm696RKaccAD
         6+Lj/CYfPlLSBIrzWOgkFVWJf+C4/bzqCleR3yTKvY2odc12hfKEUzvDhHfRA6hLwiuX
         fmidkbcrnGnqQMMjTggDmIIsDytfDBscheO7EH0BOZiwgShgBVyHNB/fd2ZTnPeKzR8u
         HPNFbqgCmtM/KNP5NqLOljU+v5MDcIOVmzXGOLaUVuouLiYJCbBV+3UNXT57gLPtOicO
         QAh17MyrEcXt1iBWXeiEH5P3/Mq6LcQ1FZiYko2edbZJEw+Zo2FN1j/sTjbIiPMbwQss
         kuRw==
X-Gm-Message-State: APuU4Z89ac8S/ksgY8DH3AqCEpNoCf+Um+49clljzj2+t8r41JGov6kk
	qd3vtv9/W6tJjqdimNnFJpgyHc2SkvDOA7Z60o/ocjpj6kQe/seMzSWt
X-Gm-Gg: AZFdTZfUSx+KdCLdIRshlckGwnJ5VrqTykTeyXKEorGQwZigLCoH58O2Z0y5+c+YHQO
	kqySnUI30GklSrbKBXD+th+mekMwEKmvJZ1/887ZnvPvvsXOwAncl3seOdaj4+QPi6nkA/gJ8v0
	GPDl9+om59wJD2Li6dCiXf7vdCBxN/K2sE9xWpuh+/Lslvsrutgsm0pyIIpJe03eZMEWl5xmatu
	R9t+CSH3IKe5pUL9bu0+Fqwpe/s3D2V/6AjqZDgNVp5ToaFE3Vvm03QLmavYSrP4v7Gpp4uf0Vt
	c2B7cQjs6pOFMmt1qoIaTNZcx4IcoIv8yV9V6LGTIaeGIn/EmlKkAXsxhM6kvnZXTQYN1r1zRsw
	0N+JzriE5EkL3DcyUZW7KiiDE26CvePydUBRTwsRO4/8l4p70mH/mgejvyLSfmogzIxkJu1Sa4g
	Iq5HQa4R2gRCeB36bc8iCceLWlGieGeokil2xOPmXSW0hR9AsJHdcs1D6QrJONP6TpP/mBelo/N
	YU4D9wQxsbRlQBHvEMfZWQyakeHUfze6nHlF9N/jWdP5Lo5UNZNm9aStTZ+nKiTFa5YJtq2CHqd
	mMwQo0SBq3bnvDWfKcYkGzQ5DAJ88tiawOAGzwMpPhqGqvMiwHs=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c1bc57644cmr9010825e87.0.1795981126635;
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Olivia Mackall <olivia@selenic.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: [PATCH] hwrng: rockchip - handle reset deassertion errors in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034269.2.13563565241278722159.pattern-ext-132.23@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The RK3588 RNG uses an SCMI reset. After assertion succeeds, the
deassert request can fail before reaching firmware, for example if SCMI
cannot allocate a transmit transfer. rk_rng_probe() ignores the error
and can register an RNG that remains in reset and cannot supply data.

Return the deassertion error through dev_err_probe() before setting up
runtime PM or registering the hwrng. Keep the reset delay and rely on
the existing managed resource cleanup.

Verification
included static control-flow review, git diff --check, checkpatch, and
driver object builds for ARM64 Rockchip with SCMI reset enabled and for
x86-64 COMPILE_TEST with reset and PM disabled. Runtime and hardware
reproduction was not performed.

Fixes: 8eff8eb83fc0 ("hwrng: rockchip - add support for rk3588's standalone TRNG")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/char/hw_random/rockchip-rng.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/rockchip-rng.c b/drivers/char/hw_random/rockchip-rng.c
index fc389832c72f5..e6259831c3e7e 100644
--- a/drivers/char/hw_random/rockchip-rng.c
+++ b/drivers/char/hw_random/rockchip-rng.c
@@ -414,7 +414,9 @@ static int rk_rng_probe(struct platform_device *pdev)
 
 		reset_control_assert(rst);
 		udelay(2);
-		reset_control_deassert(rst);
+		ret = reset_control_deassert(rst);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to deassert reset\n");
 	}
 
 	platform_set_drvdata(pdev, rk_rng);
-- 
2.34.1
