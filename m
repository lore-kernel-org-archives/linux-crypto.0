Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209462;
	b=xFZzSKo9c7vKAmacwem17VHAX+W1YswOMCNg69sORDVMBEguK11eMVItwKg6Uugc6D5t
	 jfPzyRmQiyQ3ORxObcgJU5Imcdvq5olItqElKyah8mlRgUxTj/iZOieXhsZRwTbf8LFsi
	 xsV7p+a6X21fUH3G0tmPPlWLCI+V69AF8quvNgAv/t8KGVNj2rUpsnmx72+lAalQLOE8s
	 8x8GZ2Oz2F3+AQ7v6d7HDHImVm0sv3PZJqFhz7dkBR30iTyAlegO0Lob/jOELvYfvwaYm
	 IqSR51KYkZl22hQCvOowFMxZtOCu2zQTuvVbrl71GXshwxj+ejLAagW9CBHpq/AgB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0hzYF7c73QW3tXcHlJslVT/tctCB1U1AXLRp3qttdlw=;
	b=dK3xPXxwx48bAdzUL4nP6uAk0jE8x0rLgmZjjK78dUHVO5W1A5IvWO44Bsixp526Fzer
	 974ZlnUzDkr5tXbOaYzA8oijcgtxVa7zm8ou+KAqTVDdhnzNx62NXkTpMmsM/th95rt/Z
	 MRNb0PhtE3lHkfqzCoMmoUAg8ty0IBpaSnOS4JpsMON7BUuE33o/IVg/hYxvTBGl/ECs4
	 sOhWlQNCEGcdau6Aa6k8EEoFzC6NJoliebgHZlKGtZnzL4ONw417QCbaAj9CPsyPeNde5
	 qzf4Tg7Bjg2A9Jw+CBvtvj9cVWgtUp41qGHgpjx6qNVuKWpNwhVXrfaL6Kt5NVX824g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsIQmcEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86190606A31A;
	Wed,  2 Dec 2026 11:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsIQmcEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9C51F000C1;
	Wed,  2 Dec 2026 11:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209462;
	bh=0hzYF7c73QW3tXcHlJslVT/tctCB1U1AXLRp3qttdlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsIQmcEPAAfDlfSFlCRRNCPIJ8BYsPLMqDzOgio57RerBGp2dgxfFOuKm7HaehHfz
	 dqZawX0+9cVffPsVHiB5qer9j9dnLwsTnSofijZJPv/TwQfkwieCeZjxulP7dR+CQi
	 hbv0Nnz7WBey0XkbPRuwW3iezelGFYHJyUOlRT1XxZLZNHPfZQTovFr70P23n44zSj
	 ouNg7+dBQNo5tRk6GVwgnFzY9l99R1oGMyOeSZm/UTFKkT/SeqJQ5ftqSCZDRPneGc
	 zjvspBa9Ih6UlPfrCOiDxbiMWnd3F9gS1UWxvJvyR6NGD326w1ao2BnCrTPydIv4FM
	 arp6dUEujh/Zg==
Message-ID: <sashiko-outbox-245557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on
 unregister
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
In-Reply-To: <20261202101036.116145-11-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-11-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:04:21 +0000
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
- [Low] crypto: amlogic: missing Fixes: trailer on bug-fix commit
--

commit 7b82add5b4dfd3f7bfbe49f7b05e90dedc47959c
Author: Jose Nieto <jnieto.alaber@gmail.com>

> crypto: amlogic: clear algorithm pointers on unregister
>
> meson_unregister_algs() left algs[i].mc set after unregistering.  As the
> algorithm templates are static, a later (re-)probe that fails partway
> through meson_register_algs() could unregister entries that were never
> registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
> algs[i].mc once the algorithm is unregistered.
>
> Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>

[Severity: Low]
This fixes a bug present since the driver was added.  Should it include:

  Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogi=
c GXL")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202100714.1154=
60-1-jnieto.alaber@gmail.com?part=3D31
