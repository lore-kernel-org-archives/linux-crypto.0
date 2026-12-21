Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811331;
	b=o9VB3i8hhIpQ7KIhoQgHyLdc8rAGauOq8rvv511llbFOf0kRkCDnv2+QB36SzFSmClBc
	 m4QxYLFBzAjF/GWH+pDr0WjVOb/U2vxUMQxVdVP5BVCfg3QdN3aG2pZQcHZHrbpVO/WFF
	 18CoxokstGx1LYPusKNNaNSoD4Eq5uZm0aiDy/SMXIjIacOMU9zrG4rAML4Std4XJ4LAP
	 /2AYBs+IciiAHbnPh8AbuS+lwoP9XNgsah4hTMThoqYCdl06v8oDZQRL1knq3ZqLe97pS
	 FWVpLyAynpNkPWprm12VCfY/dvH3Yukj1W6Z4mfzFUmetCEsZ0NSMkxP81jdTGNkdLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4pG2H//ANvSEndpjv0y7lCCQfUjG5g36L0MgthNSJTo=;
	b=o1Y2aWnxj2dFJFOQAqzQFTo6zO2J47mNcFMxbbJXYj+ushEXmmsvSkDuY0El1wk+I1sr
	 7gaYjYAkWGd9K6Kc9/Az0f8NlYPq+GBTcuFYmYnAmmspPIPtTmtzqnSbOvFLLIY1OoWnI
	 EPsyeLpndJEg2fH1SJqO+fNZjPtkR/Zbh2yIweZ4oQgzGqETi0LNcafRycFQ6PMA4EnLY
	 b/IhfjN8Q+4JvviyE3snMYEd6h7wda2b+LM3cGii0qT/0PBaWHAUw0+XuLRDW+DmUPGvz
	 H4520Lo2/y9E/PtNPeVU9qornnjomhd7ktpk7lnulT51g+4w0whP5Nap8OlF800/+Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulm.com;
	spf=pass smtp.mailfrom=paulm.com;
	dkim=pass header.d=paulm-com.20260707.gappssmtp.com header.i=@paulm-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hhfPehJg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B346D606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B346D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paulm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulm-com.20260707.gappssmtp.com header.i=@paulm-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hhfPehJg
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso524337066b.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 16:02:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797811329; cv=none;
        d=google.com; s=arc-20260327;
        b=B7uVNEY67UJEW09mRZt0v63vwmSG2QUEmoh7xpxNZj9GTNBBcVOKTVTBOIvXxLQ1id
         BwgabAYLcQKUulbr9fEWKC3c3iu3ERmEeVCxuUNL2XBJ8y9RG1N4EjJ09E1J6WLNMH4V
         QWcZAE/z6NO/D/b/KSoBZcog1NihX5i75TbUuY1N4Ez0hkE/DsWhXliJNW0xnrxcHPSA
         BsOPx1jgs9bX0p1S1KMD/FFdASSeXWqPzuxDOJJvVvlsTxdz2FVyEHr3nXP5RLhP3j3t
         Pl1wX5u1mnOTRdgo5zdQgyPMW3CG2bEY4QgK3YHr6RORt7mjwsh2psNGK/N1IIDHzn9g
         fxKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4pG2H//ANvSEndpjv0y7lCCQfUjG5g36L0MgthNSJTo=;
        fh=1BISGRALX6MxCJjyDpoSx/jKe44jOnzdBVyOGlkAqJ8=;
        b=aeeClk32S5yh4NhBwj6EX3R1nPiAJ+Kdws3kgmEy+NWQJXyU9xSVLxjHCcqG5Im7YZ
         whDzYAyWXq1rsz6HvelFNbCkrwfeBWRbiB8zAU4w9/SbcamoTDBz8JVVRbg+msnB9SJh
         G3ADkshtQK9Rc3AJHqP9hegt/e2K7gKNU/L6y8cwPSVLhU+RnPEHhBSkGt400bjMcxBZ
         Jd8tQCNiyB2Qv9ZEnP6T3hNRMX4XvbYtyz+Ynq+uBJWBTi5i0f75L+CGme2BxfBRIqGM
         IM5uQsxe2JBHPRmrqfQ60gLZbJFzylfMWb4sJDTFmvLN6CrGIMo1Rr2/sJDhGm6aI0Ga
         8WGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paulm-com.20260707.gappssmtp.com; s=20260707; t=1797811329; x=1798416129; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4pG2H//ANvSEndpjv0y7lCCQfUjG5g36L0MgthNSJTo=;
        b=hhfPehJgNLn7Dpn0JNZYybKu2SjazrfemM1/OB/KQwgehmmE69dm4OLnF6pafJ4e+7
         3od3IOkw0VrpxRfBpO77IdjcJLXbpzNgF/xVfSXS/UQBP08PUIoyDiQEJoBhvQ3PMEHP
         OWgmAeGboB1ZWbbp4DAEAVgpPgkH+TkCUGm5JbFli9z5NEEA6IA5hFM/NKADZGRS6UuO
         PpyQMADYD10RoLW8nxxMX+Fv1zTp0oyW7b+V3SVi4CsVxbLBPB3uV0Abzcfy5+eyr8yB
         1gi1K6GmxugCEZlY2EvQX/MqghV+N8S2iQp2yoz/p6XrDNGbJl3LsPu0wQqN1mAJp/6p
         XkIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811329; x=1798416129;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4pG2H//ANvSEndpjv0y7lCCQfUjG5g36L0MgthNSJTo=;
        b=jnwEI3GJ1HRkJaMRc2M2pxZSjsc0FI3JRMrx/diLmJ1UgOIBZjP5D10mH0XoGlLJG+
         X+l2yxrF0BpurOp9y3y2m3ponNoIoPHBwvxuou8Xh2wxWO0o6M3iWzvvSUC/d0STg8t2
         D+0GbBodTjr68S8TI2UodxKXb4bDrnV5hlQYxnWkA5OtmWHdntTjVmFX2UKBs2CJxNJ5
         bxCWUY2Z9G83AXF/HnVt4YORbQo+fkcSMUzSpt/FbsTi/r8/won8POimqYsOVx8kF3kG
         0uKa/PFH5Qjet/xz5fORh3s/eWb0RTlAftbX3nguNCHXA9CLX7H2PTWag11uhwefhJfr
         AYrw==
X-Gm-Message-State: AB4q+uHzoJ0kH+DgxOLt3fwnM+HpLGaOSxCCW4sHWlF//T2V7UvJm8CP
	Mp+Fc3MTTfjAhUMIDjC6kBSOz1f8Wn4jc5Y5Scg8Z7l2tnK+vK2D7QXyJDTaRbl8XDXlkgl5T19
	EK1c1m4N9uCGwYCSesaEPWOX9vvxNAg6Q2a9RiSNw
X-Gm-Gg: AZFdTZeNuEnUmVBOODFngQZSl3SN0XfdQNf+4VlIL+KdNilmKRbXtgzoIML/di64qb1
	1QHQDqG8wo7xI6ZWnOK7N4aep4WuEGd1+pmwcVYAg5GQDnvUWHQio+UxgvgBttkm2JPTynYI97X
	jIhZi4XRneeU9Nn9RwG4p9+V0/kDlELCKOu4/E+l545oeUtp3ZRkLZ0c+zvpHUI/J4oquiFaBow
	HzM/ZdkuJTi7ffxd4464iwiTRzIhyp4Dj4MHV4Kj3PrCmp4lheWpN0Ab8osfxiGN5DNUhob6JDA
	MvN52OFvRfGqeHhFoimUCOzoE3WmBKHTmt6GvcvPANU0ZA2+S7/8+J7XPSVGlTcisB4lOG/qnul
	jF+17YR0hDLSB4Y0Nf7pInLBEh595rP0/zu1zAzKghM2IKLmZyEDLp7gxLZyfMqp2nrIBBvIUWl
	WxXMj5dFuMursGdf2jaUYlQi3Q4JgMMaUPS7z0Yihl5Ro/QUGHGIZL4su+afcCuy0qn7Z7NQsL/
	RrK5Kc9wES5BIjYBNyQB/Xr2Ae5jS7DVw==
X-Received: by 2002:a17:907:7ba0:b0:c55:6192:70f4 with SMTP id
 a640c23a62f3a-c599c70c180mr306262866b.38.1797811328807; Sun, 20 Dec 2026
 16:02:08 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Paul Makepeace <paulm@paulm.com>
Date: Sun, 20 Dec 2026 16:01:55 -0800
X-Gm-Features: Aa3M54pn5-t5lpEJujaKgq2lh7eUFJJfDrs9sbG0NuuEAc-FuSFaTBaO9cLYHLE
Message-ID: <CAMEJyivvwsQYJ1HFE7+g+s-WvrYALU_fkQ6FVYnMh9LUYxJuNg@mail.gmail.com>
Subject: Re: [PATCH] crypto: rockchip - fix inverted hash completion poll
To: Herbert Xu <herbert@gondor.apana.org.au>, Timur Kussainov <kusainov.timur@gmail.com>
Cc: linux-crypto@vger.kernel.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

I tested this on an RK3399 (Radxa ROCK Pi 4B), which the commit message
doesn't cover (it was tried on an RK3288).

Kernel: Debian 6.12.122+deb13-arm64, with rk_crypto built out of tree
from the stock drivers/crypto/rockchip sources. The only change was
this one-line hunk (poll for RK_CRYPTO_HASH_DONE, 1000 us timeout).

Without the change, every hash request whose length is a multiple of 4
bytes fails with -110 ("HASH idle timeout"). Other lengths pass only
because they take the driver's software fallback. The rk-sha1,
rk-sha256 and rk-md5 self-tests fail at boot, with a WARN from
crypto/testmgr.c and a tainted kernel.

With the change:
 - the module loads with no timeout, "alg:" or WARN lines in dmesg;
 - 1560 digests through AF_ALG on rk-sha1, rk-sha256 and rk-md5
   (13 lengths from 4 bytes to 1 MiB, 40 back-to-back repeats each,
   random data) all match hashlib;
 - the ecb/cbc AES, DES and 3DES drivers also load with no
   self-test failures logged.

Tested-by: Paul Makepeace <paulm@paulm.com>
