Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795982623;
	b=kTFnsRQgOUwgIuNfQh6xJkvBzMCe5wlXsUQq8o9nPmcBu2EuP829ogL8BESUy2xZT/RG
	 ydO9AiysGmbUITuKvrG+Z86V1ACU+x89DoUZ2ZLlFX8EMYUYdhIeYhcIdKfnjsCRJJw7Q
	 f1urOS7GVyurulTcDUeLPv7iHbY9x0Z16uqI+9hVVQJaKJGTDhKx6QhBKSy+k3A8YJm+9
	 d/UEV6UK3koReFNSxgpgdJ+vUhe+OTM7zNpn9iKYauwHU989B8Wo86qdxjy86LxgN56XZ
	 owJjNizY7qtF82O80kf5UJAVfJ79xgjECFezu/aeJPqpjgrViDEUfJjdGEh5559l6sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
	b=Xh1UlUKF8779SkZYakb+22GGRytuzYMwB74grKdtDi58BplW5f/of5Ccs7a4PNxkpQem
	 /cWE54ahXVDktvaK01cq+N3xOU+GiNBzFVppZrSgO1YJNqzKIHc7IIEKg8bFvZrZMRmMa
	 5Slaj/AJ9TQ2di/IThhP5cCEiBZhTyg5ZU1CbaUU1HDQGgEkKoSDP9tevtJLuTAqAEJ/3
	 WhaNmZRkLtwI7/aKdTC1uwi1qmGWe3gd5TfFwI9ngJRCeGDZ7/G+hQNEMMmrnCaZi3ZGF
	 rMi+8FdjIOgK5X+SQEnxKJP6YCpyGspucHn/CR0XDMmlWEY5NrZrMIo5Xth0yvPuY3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FGgLRsci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE69606A323
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 20:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE69606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FGgLRsci
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db763cec7so9740778d50.1
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 12:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982617; cv=none;
        d=google.com; s=arc-20260327;
        b=SS5CNZYIVea6ScVZIE7Vb950/IesIK/xpDyDkArA48o3S6o2geG+cRfHWIXLGxAXz/
         +v3jz78WnjtcvEs3HTlJg6x6arGCY2aiAAdskx+6kfnvY8VvfFHhE+30lmAq9FzAN0+Y
         64uHbvBz0kQzlX5YFCI6RSF64bq/gLRQH3TVrcG2TGuyYjq09uIpmrbxUIluEBSkBRbk
         HC11BfFiQwWZpfx7FkmTM/7ujEZjuw7fCD2aXXs8jEkHtozHHgn2MMa1tlT5eIhBl1/U
         okEkmtB1tdtOp/fpNV7YvQrpHby6ibPA7QtCcKO8boANJ2lxIJ/9E5weD7cDe3t59Y3b
         ldHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        fh=e6ujQKZbWV132JOlElli0wSozGGLqbTIG8t/t6gtZG8=;
        b=RpCqC9kazffkadPT1ApcdNCNptx5XJwQ6d2REdmsL9yV/+pUf2g0MaLL7EMYRQ6wNP
         YdURkFRq2h1xZEyXWVqMe0hYR3wB610fdJoMkWC/ofczbn5hZ11yWQIEvPBRHhECnzvv
         e+nIyvZw51JBreHIR2DVeOXCWVC+O4khdhBfoihKFQ7DERouuCBiJ22qjrsUZnjSbq5m
         haU0FzoZ0quksseNLwlMMl7TpGB15CVQXuGqnk5V5GxvxB2SonQ4/26zPOiL9hysdzXa
         YPYhoT2ZKaJDqe/WkscN/EMxZJyzP1ngd//qg5f43/YqxoSXztqxwYdK0UUvqU9SyTqn
         slAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795982617; x=1796587417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=FGgLRsci4c53sJgYHg/muUsh60pY9eVU9ylYxSyDsSxJbkPNyDC/17SyD39mRHmfHt
         0K8760RhdM5fDVpZKmRCxidIwRFM/OTP2r9ZmaMMeCTFgA20Cv6hJ2r15NSGreiIiKte
         0fju87DJVwoSGkr+VER3LV2zz37i7hjN3nsJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982617; x=1796587417;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=omNKH46AFpq7jqEUoK0Xv3DMjy2v0hnyoHzR3RlAg/H7LHZIo5AdrhCvEtPqpWJlD0
         w/RQLerZcGOODrbgD5BZmrzlCXE6H/FfG9dTokXtZ2DwkQnj8638aONbCqI0LwVBQGUr
         zLI5BoGng/me5ck84hSu+Cl7VKKxkhXjv61PO5WHD4iNQWJYON02vjHh380tP9WTkBUh
         iYjtHpV5dyhNomBakRZBBBz8ByxLBGdcARB/eg59IFgdLZWRLu73a3YeEAqnOecZ/JTf
         DBGc8XEajEHC4zoufDYGj6s/EXiPOKNU6MSb9qvoHO3ob/RfyQkvB3uYnN7SwPen19q/
         aQDg==
X-Forwarded-Encrypted: i=1; AL+hErGHBz5n3FnJRPXhw12UTamjryv6xFfATQgTCq6EARO96r8RrlCLNpzE6y10lyUm760+R3TKAB/svB3C9tQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SF/kv1VaRSqV9Nnqpf+e6/DTNcuWqBzgmQJ8BytCzsDQwA1En
	m8yBcsOTj6pPnyZtFFhCGCY8K6rB/rRE4BkpTLy3WZ7KTeGNy2Qw3twbaoCAjvrZDKc8WOI7sEd
	nEN3Nm9I7IPYV5vXDfhXNXm/m5LkUCVxT+hsBjWXHag==
X-Gm-Gg: AZFdTZeBWJiXmzcDlE0otc4gpoJQ43hfeFKNpUhppPS/ktegcizagznltS1g/q4gzg5
	cZcf4yzm57Al0SnEC01V1l78VUnSr9IRmjxhaYfrdcT0asRFPZiU4KJzsoeVcyTUIPo11so0iyk
	SqF9ETReSkPMBjQQ75TjVYdSgKx/xM8gEiP3YYpPFZ8FXKZhwr12usaHRyy3qp7ZC76O5zo04y6
	9A2nxezIzVz+pUyhuErRRYBgT+sNd+Uy86g4HzHjGq3TBmo9B2e7HKvWBl3tmZnPi2S74hRIj0n
	AE8BZ/sNtgiVZfyM0L5fW2ObKe6e37hjoIjRmkBFrMiwmMroni6dV0N1JSq/DTA/Dt6uYNeUPbm
	NSSHCNT3AQKhTPPlhGkKNE6F/b0/n6NKZJufsI2lm+JpRKEbEgfAJ1017lOMUT0D03nmYpSpT7O
	6/Zi5o3QhbzkiugSHUwa9S7U4WOTC2kRmJ9mJ72YvqtKui+0EPKMzR6WGMCphUn9eZoobWQ8XR6
	DJNxqxnP9gzUcA3rX5o8P+kXaP8KZUMlunM7HjHyZb99k1PoTEHTHf5K1Q=
X-Received: by 2002:a05:690e:804:20b0:67b:eda0:b411 with SMTP id
 956f58d0204a3-67df44259e8mr7435660d50.48.1795982617314; Sun, 29 Nov 2026
 12:03:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 20:03:36 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0015@kernel.org>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 20:03:36 +0000
X-Gm-Features: Aa3M54oI2DCcGGYlW7gIXMt6HV-OzXFvoEEorEPclvpDTAChnMXpI8mUI3CUiIM
Message-ID: <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Eric Biggers <ebiggers@kernel.org>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?

Sure, thanks Sasha.

Herbert, Eric, Breno: could one of you take a look at the 6.12.y
version above? 6.12 predates 9420e628e7d8, so the shash exit path that
the upstream fix changes isn't there and only the skcipher half
applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
only, since I don't have NX hardware.

An Acked-by from one of you would let Sasha queue it.

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:42 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]
>
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
>
> --
> Thanks,
> Sasha
