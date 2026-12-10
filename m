Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905734;
	b=K4KFlexH4Z0+eL4jkk6OroCZPWvtKdIXGo/mziD0gvov1msG5Yhb2pJPy28ooQNkRmh/
	 WEw9tPOglcPh6c1s7qkZVrC+2n1vjtuI5bgX0vFDvv1FnDLnnka0GP1RPsKG9CRXa5X/l
	 aUrebOIQ0k0nebXbRdwwBgZcQjLFwEbH7xDg6RmH2uifYVxm9bFmncZkr+BNZF86g2eNU
	 EOU5I+Nawgbiyi36Aj/wPXRhzbA/S1PqCESud4smK7HkvHpdJ9QKSeMWBm3hjh6N9QDlT
	 /7cd4iJ0mHdWfdN75x2VKmXef2iZ2HMwp3KLVzvIiH6kWJaV7jkr4TOlae318d/MFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905734;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=;
	b=kYdHfvTTtUMzN1JYS4oCXkXxQPfHGFNdxWQ+k0NHc9Bc9SCFrBVZ4tV6kALFVXaYKWVe
	 /BWEQ+Ryr1tcO932MPrdI5AfEsFpjwqwYqRXAMPYnX5IFIYpNyr3J1JsIZ07uIO7pfXxP
	 drKyvPCARohBOOQF5qztMMNMZ1c8eDJY7UowEvkUNAxmEG47+RzlRsU0J1On1l4jjFU8P
	 TJgFkHpD+mbASZNReqXYpEB7h/tNoLwb5RzDtcOR9odMmPmQ5nmVDFLAEV4PuCZoCIPCV
	 94pUDbZLA//SoMRSLdrtkmK34Iw1TJDE5sVeoTsHF3/J6tTgu479yZVz8YA2H+IQSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn5OqtI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B359606A325
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn5OqtI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15CD1F00A11
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905733;
	bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jn5OqtI+3z8r/E7X2SdzaTuzqaLXTL7oH7xFwdmyxeb4BN4Ld2RS7ATgBDTH4/S4p
	 xe3HOR/lNxrbmpK+yQaRmlwruia+VwxeLy9JU+xM9ilMFszeR/5WLLXDF2ntz27PBy
	 fSy0EnbSXjX8806IZ75Auy+5Yi5FlaXD9auYm0CzByLq0aoNjrbl5neB/WG2QcFWKb
	 p048rySx4HNx8pTFNq0zqKvX9H0s2tyxqk/8ldW4AzaMrYlEKW0bS3Ze40IWy3F1Bk
	 r53IMhs1mtC0WIhHE4eECI2pHI8AkxJF6EX8nZfH3EuejUJKdbrlZ1qmTMeR9gqa1l
	 qbb+pFoNI9m0w==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso367425e87.1
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 04:28:53 -0800 (PST)
X-Gm-Message-State: AB4q+uG9LX6Vjdw7kRbeVjpf/V8qcHbQYD2U8t5rOy2KvwVl4WWBAFXa
	D52uH0b2YnQ0NrMAWTPSF8795JPTqOmryEJmL0m7325Od+EvZ/GnNw3PNb+n1DOVwuPNw8SbyIk
	hoMipzi7g1oY/xk0LNJdKzwLezpOPx0w=
X-Received: by 2002:a05:6512:3416:b0:5c3:3dfd:c4cd with SMTP id
 2adb3069b0e04-5c3b4b7220dmr1472476e87.44.1796905732480; Thu, 10 Dec 2026
 04:28:52 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083159.82775-1-ebiggers@kernel.org>
In-Reply-To: <20261210083159.82775-1-ebiggers@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:28:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
X-Gm-Features: Aa3M54r6tp6jeHljUzb3wiahgAVvO5fu8mKj_MlCTJCPamzppGJxIPctqLoggZs
Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
Subject: Re: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	Olivia Mackall <olivia@selenic.com>, Imre Kaloz <kaloz@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:33=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:

> Per the "Intel IXP45X and Intel IXP46X Product Line of Network
> Processors Developer's Manual"
> (https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp=
45x-ixp46x-developers-manual.pdf),
> the IXP45x/46x RNG is a purely digital PRNG with no physical entropy
> source (Sections 2.1.19 and 24.1).
>
> It uses a 128-bit linear feedback shift register fed by a second
> deterministic 42-bit shift register, described as a PN (pseudo-noise)
> sequence generator with maximal period 2^42 - 1, shifting into a
> 16-word (64-byte) FIFO (Section 2.1.19).
>
> On power-on reset, the FIFO pointers and all internal flip-flops outside
> the FIFO are initialized, and after reset clears the unit initializes
> itself and begins filling the FIFO (Section 24.4).  The hardware exposes
> only a single read-only FIFO register with no control, seeding, status,
> or health-check registers (Sections 24.1 and 24.2).
>
> Consequently, as documented, it provides no true entropy at all.  After
> power-on reset, it deterministically fills its 64-byte FIFO with the
> same sequence on every cold boot and every chip.
>
> Because ixp4xx_rng_ops left quality at 0, hwrng_register() defaulted it
> to 1024, crediting full entropy to the kernel CSPRNG from a
> deterministic PRNG.  Lowering quality is not a fix: any non-zero quality
> would still allow hwrng_fillfn() to credit 256 bits of fake entropy and
> prematurely initialize the CSPRNG, quality cannot be set to 0 to disable
> crediting, and /dev/hwrng should not expose a deterministic PRNG.
>
> Remove the driver, its Kconfig and Makefile entries, and its
> MAINTAINERS entry.
>
> Fixes: d7174bcb919c ("[PATCH] Add ixp4xx HW RNG driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

That's hard facts and can't be reasoned with so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
