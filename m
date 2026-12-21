Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881803;
	b=HXfERf5M7iaFAMH0sN7S333CIRRq5eW3xIOrLCi869SDZdqHfc1MWS6iw+kOM8NttpZc
	 +Ro3fijE4Q7mIWlabnBiCLT3y5uvvX6PUDGyUg1ZfetDLGG1+VTJOrZ+7LBGiq+ixiJ86
	 r7qnRw4I20arf0UZ0T9O1TwF0W9UtmkTRMACMaNJc+FdpVFeZJO7K+AXRKPo3jxJ7HSy5
	 vQGoJdA5t/tvne/E3Fp90yU6D0XGQzpOVBoFiGg6vgr86fhysu80R1lISjJ99DpWIvNhB
	 9z7eVDEmMJ8klxcAVN6EIrhPG32FkBKJCW9AUpA/2qGm6AGoGfWUZtLDE44QI4vEjLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JFV4tx2YWWN07Q3DszVheYSAPh93zsaMeg4K5toRMEk=;
	b=xexv8d2AbFKH68hH0LgWDp7JBjL/bAMDdbsqT+Ix6HZQslXVTrrkeY6zviBtBCFxE953
	 z8tLD64I23kj+fwF+fpI4BAlEbtjFkfyOo/qxTkRwehigcoQOhMHq9LyaHQHx/uOZpXXK
	 RBPJOY0Hxag+k9OoRT0VIk2476KSiI9a5PGf9liO/JX7Byh8oUdYSANEyMgMv2tnAbPwo
	 +F64nAKs6yOWOo08vaRdwGEtRDQmCPaW1TMfqknYVtXjQj11vl4T+737yfGVDnL0rY6qU
	 ZhbaFZB7GwxepiBkaHjgCwx5HKqXtqL9HguxYX8xUlffDV+osflv3Y8hfNTnY94ZPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b57GRX0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045CB606A31A;
	Mon, 21 Dec 2026 19:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b57GRX0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CF71F000D9;
	Mon, 21 Dec 2026 19:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881802;
	bh=JFV4tx2YWWN07Q3DszVheYSAPh93zsaMeg4K5toRMEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b57GRX0azsqas/l+o/ZhE4wRL1ipojua3dDXNTOXabGFclGOzVSjA9vSRz+qOY9DM
	 75/E+3UMWjxzoEtNwyxNqsrFWqADq2L4A86Fr8U384JA5GTVI6k7Xd6t6gUh0q9Had
	 /okKNOnBncA09rWcskARqTSXKbJvqmYzvcbMjr/5FmZnf2uPCmZXUGd8ALCmMULa1f
	 q2zo0mxOgBhS5R4aetuxGRts4ZCHRpAFP4lsqazQxMCR4TBGj/QzsFm0FoDNOQt5FV
	 c3XkR9ayhl30yP8448EC6HhoEfqMPai/pxdWYOIUOM7vCWIZdmJHhfJd2Y8m1Vz7eu
	 h4YY5W7OcdlRA==
Date: Mon, 21 Dec 2026 19:36:37 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: rng: amlogic,meson-rng: Add Amlogic SC2
Message-ID: <20261221-moodiness-splashy-97c414ab4065@spud>
References: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DDJPuRK1U1HV2pks"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>

--DDJPuRK1U1HV2pks
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DDJPuRK1U1HV2pks
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl/xQAKCRB4tDGHoIJi
0plQAQCXvdokhdC1p66keyB+0v/JJwrvS89LnJ9zh6TzyaPjdAD/VyZV44U+CU4W
OX6Nguofz2Zg8uqct9G/S6+tB5IKRQk=
=Z9zc
-----END PGP SIGNATURE-----

--DDJPuRK1U1HV2pks--
