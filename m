Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671074;
	b=ZdcCSebEyg4jki1tIxW+4VvGdHc2UK1D0fIEsAUSotjYMX/v97QqdnPj3ZuT4o+Krqbx
	 2vGzX8N3UZimaYuOgXwbbpgqyMcaWF9wMcqAVMSsCVyF1moaUT+qxujiKkEGZiHgcR+2/
	 mRQruQKh9Xpq7CJ6Jk0knfGjsKi15z9A2wcOeiBAFDMbPpg03idEvYcTr/0gBFrps74eU
	 hQesp1eXzKlisn3a617oJ5+0Cgxtit3o3x1wM78db9FfKcvb4DsFAVLVSzkIqgi8o8ZSo
	 0kE4R9t9E0dU4ACsKWGN/0/h1+PtmMRmK/FqWZphNgE366HtTO/Z7UR8mtT2VSzSzIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s6JTcjbEMSfuBOsDy/CVXehjX0dPaO3S8ND9UBchbKY=;
	b=XzC0l9ewi7sQ5O2fNnO/gq8KYOXAwbbWBN3DILUoR9mIK7Ele7fKcOnYY8mAcuM7R9EM
	 Kze0o/JioX/1dGfV3O6WZp+9eSeipfmFjXe6yk9y2GVoCPtvGicE4vEUz035lDG+nmty/
	 6ujaEnItYhOYL+Y49HP13VY1XiXrNXPF+hotKEhgWPg91W0dWoJH+0gyslz0/nZqisIHW
	 djSovdTHFyRMCYrecL8TSKluZEoME1A+PCliyuhefkm8l+GG6pdlRh80hn+R8hZWAOIbK
	 QriNrfhi0Jq31q1f9fQMnhzOuYWhVLnt4NrAxrvqxDmetOldhPpVX+bQvxiZy3u+J+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKb2EIpn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66240606A333
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKb2EIpn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96AE1F00A07;
	Mon,  7 Dec 2026 19:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671074;
	bh=s6JTcjbEMSfuBOsDy/CVXehjX0dPaO3S8ND9UBchbKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YKb2EIpnHzEZiFUqOj1+BgtvkiwPXdRUBcv3sdMIPUoIOqfrN40n14rTzL34kD23O
	 DGx9dFGibt32ZLkelUdP/fT/ZGgymOZS4AQw33/rUHJb98cRVwj/TwkKqBRUygZCLV
	 6zHyPgkWNpY5ej/UgvfuUZb1vNsrMgosIzX4KUEaUDX23LJs+BRw2dx8JBYdb+C57+
	 b7quIuTVcNSw9NKAkH8BED/0YMRh3T3I6A2LouKZIIfSlYFncwQCCt1Om+HqoAOCS3
	 cfpJkHAqRDn8972TR5CBhJNqIX6MCdaFj7NaZRlnJI102YRnXaJlfHzvGJHqB3rJ7w
	 MgkU94F0i+70A==
Message-ID: <sashiko-outbox-254857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: jitter - fix permanent health failure flag
 using &= instead of |=
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207182130.979842-1-rc4d5a@protonmail.com>
References: <20261207182130.979842-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:17:53 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: jitter - commit message cites removed
  jent_kcapi_random()
--

commit 3844899a4d316ce842d0dff2ce8f008af70f74dc
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: jitter - fix permanent health failure flag using &=3D instead of |=
=3D

This commit changes jent_read_entropy() to use |=3D instead of &=3D when
setting the permanent health failure bits in ec->health_failure.

> jent_health_failure() only reports a failure when fips_enabled.
> There, jent_kcapi_random() panics on this same call's -3 return
> before any later call could observe the incorrectly-cleared state,
> so the bug has no observable effect today.

[Severity: Low]
Should this reference crypto_jent_get_bytes() instead of
jent_kcapi_random()?  jent_kcapi_random() is no longer in the tree;
crypto_jent_get_bytes() in crypto/jitterentropy-kcapi.c is the caller of
jent_read_entropy() that panics on -3 when fips_enabled is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207182130.9798=
42-1-rc4d5a@protonmail.com?part=3D1
