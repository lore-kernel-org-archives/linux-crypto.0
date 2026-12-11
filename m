Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018767;
	b=p0iRCoAlAVbMZrebrrehY0nnCvlWibNAKbTtlZxulxEEvBGii7WrZQ5Kb1YIuWYjcbbe
	 UDYQJwPduL4TzqBx0ddvSa3HS+Y+T3mK2oBF8PuJXTdTs8Yn91E9zR3fbjaMPf0sMyjzw
	 6NVt3f0G6/vz1BEqv9Qa4GSCxdkyhkesYlj4F5gHXSvESaJHt9zSb4Dc8Kwbbv/f8Q9zh
	 b9es5h9GK3ZI4dEeIQtZjkqy7hFWpotQkz/s9Nz716L3Dfu2Z+gfFHGb9AgeUNTHhvkDY
	 AOUDB3FJKYytpiY9Z6uInCrLaHsT1bk1o5f5e4AeCgFPKTnpdknlor4VMjUatoDS6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NzG3o3Gp/501my0EAYncqZnlbyW+LuG9kcCMo0DHMlE=;
	b=M33NK81+jndcmgCpELiKWA+z+f1yHqnwWrs0cVjGVJuqJDUZuDSp4z5BD4FoC98O+Jje
	 Bh+jY0gMj835f3ke3JMQx+Gxw+vciK49BCPIdyRdwWM73oNUdc5tJ7qelqMZpZisUywSy
	 YeRPZYks47kOfeq/N85Pm38A1R/OSCwWyGm0CpGNAJ3YblWy5yd0M7qQZ8twvewAX4lT9
	 H0nvTlV5rmd5GeFV1smAvy3EkxkXw82GilvDnAcZfeP2Ugiuvfq5COYde+XXNeUFzNyUk
	 H6+INrF3AkrYb4HMEM//HbMQbqTowlQxzuloDAhe4P1JFO3SwIadMCTnMrdI4q2qyWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3wQGWbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A13D606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3wQGWbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E6A1F01563;
	Fri, 11 Dec 2026 19:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018766;
	bh=NzG3o3Gp/501my0EAYncqZnlbyW+LuG9kcCMo0DHMlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E3wQGWbNLEYgDZQLlTMkLi5y8xfEb8jUWTa70xzgkTLX+DEk/7sm45ANoBjp+26lJ
	 9tVicfSkaLNnQPbpfLzPF1QbN5tliHHS3Mck4pwRXMCuqegQPNgk7QbiaZj7vp8BSb
	 nIssSYhOuhFymUWSN9/j+lryREBQPybLmGa4gdpPvxc53SM2FS48BwMVbPEk1JOlDe
	 28GlkiMm0jLBYG7qFL2vGBOuJb8ihmG+3aHfTSm6BIbBrEWvr7QxYVBFEAYjyBTn8B
	 n0H5nIUT2qg5bLOErh0L1mv1Y0wiDcJotTViVyVxDjt1qYWg3JS1gdEcFH68xIa+7I
	 TODR8rS4gDNHw==
Message-ID: <sashiko-outbox-264466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] crypto: hisilicon/hpre - fix missing DH/ECDH
 public key validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Zhiqi Song" <songzhiqi1@huawei.com>, "Longfang Liu" <liulongfang@huawei.com>, "David
 S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211193512.1450839-4-rc4d5a@protonmail.com>
References: <20261211193512.1450839-1-rc4d5a@protonmail.com>
 <20261211193512.1450839-4-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:52:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: hisilicon/hpre: commit log contradicts
  dh_is_pubkey_valid() fallback
--

commit ffd7be81f73c955d2fcc74501b108c7772222996
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

This commit adds peer public key validation to hpre_dh_compute_value() and
hpre_ecdh_compute_value() before requests are submitted to the HPRE hardware
queue.

> The generic software implementations this driver falls back to do
> check it: crypto/dh.c's dh_is_pubkey_valid() rejects a DH public value
> outside [2, p-2], and crypto/ecc.c's ecc_is_pubkey_valid_partial()
> rejects an ECDH public point that is zero, out of range, or not on the
> curve. HPRE's hardware-accelerated path is the default/primary path,
> not the fallback, so the DH/ECDH value check is normally skipped
> rather than normally run.

[Severity: Medium]
Is this description of dh_is_pubkey_valid() accurate, and should DH
validation stay consistent between the hardware and fallback paths?

Since commit f66a211e8c5d ("crypto: dh - Make public key test FIPS-only"),
dh_is_pubkey_valid() in crypto/dh.c returns 0 immediately when fips_enabled
is false, so dh-generic skips DH public key checks in default non-FIPS
kernels.

Because hpre_dh_set_secret() falls back to dh-generic for sizes unsupported
by HPRE (such as NVMe-oF's ffdhe6144(dh) and ffdhe8192(dh)) and
hpre_dh_compute_shared_secret() bypasses hpre_dh_peer_pubkey_valid() when
ctx->fallback is set, those groups remain unvalidated in non-FIPS mode.

Conversely, when fips_enabled is true, dh-generic also checks y^q mod p =3D=
=3D 1
and the derived shared secret, whereas hpre_dh_peer_pubkey_valid() only
checks [2, p-2].  The commit message should describe dh_is_pubkey_valid()'s
FIPS-only behavior, and the hardware and fallback paths should be aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211193512.1450=
839-1-rc4d5a@protonmail.com?part=3D3
