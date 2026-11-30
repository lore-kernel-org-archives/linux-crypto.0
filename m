Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008922;
	b=eAjhDMXp+wcUTeI6ZC2FgoPWPuEqQpgfh/2lw3xv5aOfY1lPPFnxnwqEtaIEvJKRN4+B
	 RZxdmNaOzvUT2D9kR2pSdfvuh8TL7wQxu+b3v9wM/CP6QilupcLrJuRZ8oLCpgiLNoUA9
	 uzcuoF59d2DDljQUaC7OnxutqcejwAVFl5mDmODRZrnhCTMeb4/HcaN2CCt+LPBGIv6pp
	 u/y5iIRp9HF+oCgDnVYOge9fDdIlBD0wtEwngylaA5+/INcJnDRHpITx+v30gJDk6FAg0
	 R2zptpCpZN5WcZttBCCHw5aeD5h9NVu/TFbUaLErBIrY5t3YzVKLonlYi2gMR1e2uKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008922;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRTQqAQU4FM0gTXf+B34cTDGtvNIvl5h2oE2kxZOxyw=;
	b=3gEco4Enz28/0VoVipW0USmaEnLL2L/690895laP50QLp81Hj72l7z+9dQbycsqfejAy
	 eBxsS0YPug7SRfAkN8oPvD+Eya9JfkhfrassKBZMK2Tm1xy8ZGW6cJDL0oW+85epoPNBR
	 9cHTZy7Gtrs+1TWxla56SoFfcwSoT+ssS1TflRICbNJEvkyMML8QpA50ln/3ljv5XZ4uW
	 eold4ttlUFsIn72EbMVDTw7IXWuoNTU3EEE40UWpwRIRIMruR/T9z2egNYe01DLAUlKW3
	 krYDCGMDX4yDB/8SFXyYr7qxjpzS4WWPsI+nNHgMROGXMDMO+5OeUz0irH3qFGM/R1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnaaL+mn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901B9606A31C
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 03:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnaaL+mn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB5C1F00898
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 03:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008922;
	bh=uRTQqAQU4FM0gTXf+B34cTDGtvNIvl5h2oE2kxZOxyw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=XnaaL+mnb0oANdhvm0nytVcl9b6+eDtZ5vgEbXA1cVLfyqoZwg49A8N65nd7VUDB/
	 2A7Yjn2zcD1yGRSRZbwrdS0sHYqWwjzaZayTHwCfHRXKS7benIj2gIyclsX7xeftEy
	 oamxf7wccsPRDolwtXxfSnoZmcSNmkNcFQWxO3PUujXE3es+x/CAkk9iG1ckjrWjvJ
	 5dLcnezo9LHwuDnNaVJq79Lcdz+bLbZg0FIMASt9Osp/QT2MqT7d87BbVVUmF0+9Mo
	 11CIpMuvW7I0ShQe+0IGnVFHcEDOCnuG95s2hzUi1WUmq2y0J6YDjWKlL9krNEFEpL
	 abplwXZaMldOw==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so95730451fa.1
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 19:22:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpK0TpmAQm9ybHjot/QqzbSepM5DXY6CFjJ2leW2HRHUgblnlDvIvn+s1LQ19yyxJ3xVq8Pu10Ea7bI5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LgSDx78SJhzgr1tsjxIn5RqExA5UYD5/KFD2jQ6+HqkbRZWvx
	osfhFatKlA6VoK9kWo6d8jIElcrMmClQH+1yb3xiGMl7moTme6kwZrjA51Nt6/03TVGhLkMsHZ5
	IY8SKj132swWzdePfPCSWqk53dWPEF1g=
X-Received: by 2002:a2e:a590:0:b0:3ac:43b3:d926 with SMTP id
 38308e7fff4ca-3ae7facf693mr82192171fa.8.1796008920725; Sun, 29 Nov 2026
 19:22:00 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130020253.3574516-1-alastair@d-silva.org>
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 30 Nov 2026 11:21:48 +0800
X-Gmail-Original-Message-ID: <CAGb2v65DktjDoB8=nJCvRE-JaZRgVubU0DU=Erp7Te46OQ_wcQ@mail.gmail.com>
X-Gm-Features: Aa3M54ptf6CnI7qw2T-aC3vsZ1sA_SGDK5Bc8ylFj2uvdyXCCVvL22XZctBp-xs
Message-ID: <CAGb2v65DktjDoB8=nJCvRE-JaZRgVubU0DU=Erp7Te46OQ_wcQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] crypto: sun55i-ce: Add Allwinner A733 CE v5 TRNG support
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	Olivia Mackall <olivia@selenic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-crypto@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:
>
> This series adds True Random Number Generator (TRNG) support for the
> Allwinner Crypto Engine v5 on A523 and A733 SoCs. It also enables the
> device on all supported A733 boards.
>
> This series is rebased on linux-next (next-20261125) and builds on the
> following unmerged prerequisite series:
> - [PATCH v2] clk: sunxi-ng: a733: Keep SCP firmware bus clocks enabled
>   https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
> - [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from the fir=
st one that has IRQs
>   https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
> - [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
>   https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
> - [PATCH v8 0/5] regulator: Add X-Powers AXP318W PMIC support
>   https://lore.kernel.org/r/20260910-axp318-regulator-v8-0-e906a61a7f3d@b=
aylibre.com
> - [PATCH v2 0/4] serial: 8250_dw: Allwinner A733 UART support
>   https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa=
@gmail.com
> - [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 suppo=
rt
>   https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
> - [PATCH v2 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro suppor=
t
>   https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org
>
> Tested on Xunlong OrangePi 4 Pro (/dev/hwrng).
>
> Changes in v2:
> - Move the driver from drivers/char/hw_random/ to
>   drivers/crypto/allwinner/sun55i-ce/ (Andre Przywara).
> - Rebase onto next-20261125 + A733 SoC DTSI v6 (&hosc, 4-cell GIC
>   interrupts) and OrangePi 4 Pro v2.
> - Enable Crypto Engine on Radxa Cubie A7A, Cubie A7S, and Cubie A7Z in
>   addition to OrangePi 4 Pro.
> - Add base-commit and prerequisite-patch-id footer and lore URLs.
> - Link to v1: https://lore.kernel.org/r/20261125210532.695823-1-alastair@=
d-silva.org
>
> Alastair D'Silva (4):
>   dt-bindings: crypto: Add Allwinner A523/A733 Crypto Engine
>   crypto: sun55i-ce - Add Allwinner CE v5 TRNG driver
>   arm64: dts: allwinner: sun60i-a733: Add Crypto Engine node
>   arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards
>
>  .../crypto/allwinner,sun55i-a523-crypto.yaml  |  68 ++++

This binding does not exist in linux-next. You are missing at least one
dependency.

>  MAINTAINERS                                   |   7 +
>  .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |   4 +
>  .../dts/allwinner/sun60i-a733-cubie-a7s.dts   |   4 +
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |   4 +
>  .../allwinner/sun60i-a733-orangepi-4-pro.dts  |   4 +
>  .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  12 +
>  drivers/crypto/allwinner/Kconfig              |  13 +
>  drivers/crypto/allwinner/Makefile             |   1 +
>  drivers/crypto/allwinner/sun55i-ce/Makefile   |   2 +
>  .../allwinner/sun55i-ce/sun55i-ce-trng.c      | 377 ++++++++++++++++++
>  11 files changed, 496 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/crypto/allwinner,su=
n55i-a523-crypto.yaml
>  create mode 100644 drivers/crypto/allwinner/sun55i-ce/Makefile
>  create mode 100644 drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c
>
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
> prerequisite-patch-id: 85db03df3394cdcb2780a0da122a74b2c1fe220d
> prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
> prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
> prerequisite-patch-id: ef2f0344452092edb2221b93c44a3e82cb896a2d
> prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
> prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
> prerequisite-patch-id: 079d60101e1b9e5425458060314bde3e9cc2fe4c
> prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
> prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
> prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
> prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
> prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
> prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
> prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
> prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
> prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
> prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
> prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
> prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
> --
> 2.53.0
>
