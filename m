Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004185;
	b=4Ib63wMQZ4SNx/oVcdvUTbveU27RGf0JaSyONsTlr8ZqvuCBy4iTe9HlZpvAnN+A/ms5
	 Xz+gQMxTapRa668v8jMAoY4KADVsD+HD1EosbKyECJS+yu03ZJ3mNA1fewHduFEO3Dv/S
	 YJS07iVh/IhGMDLY8uQdQ8uojvTJhD2hg8Xy20lL0DwH4F6DQyELRi2Lcyk52sUm559AY
	 bCOgy+OD3b7nXWdNX8SJjLaUVzYQrm4JJqI9hbr8p5ZT4NWRUnSDrOsORRzIVBcyk0SZT
	 Con/mBb3J+vMRLd4VJVrzZaaRg9cU/Z7Qip5xF4V8Yk2GVbxEdWpriBN/NLIqy5zEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004185;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MX55zSBzY5gSohOG5XtPcV/kUI+89i/78ZCRDmahSOE=;
	b=U6iHNV39NTETWDY8x2QFaXuZ722D/Vd6ts79bxb2wKijipk9+gptzbauJMCv/72gEm9V
	 6D5MVLlvM78pN1SiNxlkIcH+73KofWDX7h3olswnuWLdvHLv7uDrcIzwof2ob1tvLe9cW
	 Gs6wCe8eyp9hRSuZi8ome81FaldrtXFnkE42S2LWtz5Wh0uydkVPQBN6P2LybuXxtFtMR
	 e8tmnCjzSpUf36hxWmBLfr8yblUleOwJLtYc5yMVU7a1pWvU3p/xbsN/jZdcsNUv8LKi2
	 PuSzKZVQtYy8DiuHsO0pyWGDFQUzajWUSCB/JhqbtlD5nRf/RKVlMkvlVXBGVylK5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=y1R6kgBC;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C91606A31C;
	Mon, 30 Nov 2026 02:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=y1R6kgBC
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 3120044BB3;
	Mon, 30 Nov 2026 13:02:53 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004173;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MX55zSBzY5gSohOG5XtPcV/kUI+89i/78ZCRDmahSOE=;
	b=y1R6kgBCev4BtojKbZNy5qv9ArGxsNavpk8bOaHEOQN9gORe9+iqXNzYO5rpY+VAUZocZ6
	Jf+BLpIBh43GG22oDcykDGFY1ezouqhmiCx+6+02paVlm6nG1VY0IXBfL4KvuylnNMEe6o
	gnIypOt5PIX1XsOjERnlb1wWHme1YsgATbKac9DGe38Mk0sNc6v8iqsrgEunD9aIvJfWaK
	KboUTsbXJNuwiEJXFAimbf6l2qNQlsgWcGcODyrKNLwMNN59PSktVDhYbDHjfRyEnryjHP
	u+lYLmh2m1o6rGhGCoizyup5OH9yo1vfM3GjyUGsB/+byLgv0yA28Ps/GZPYSA==
X-GPT-Reason: legitimate_transactional_technical_communication.
	The email is a technical software patch submission for the Linux
	kernel, which perfectly matches the technical nature of the "alastair@d-silva.org" mailbox.
	The sender domain "d-silva.org" is consistent with a developer
	persona, and the content contains highly specific, non-commercial
	technical data (git diffs, commit IDs, and lore.kernel.org links).
	There are no indicators of marketing, urgency, or phishing; instead,
	it follows a standard open-source mailing list protocol.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 0/4] crypto: sun55i-ce: Add Allwinner A733 CE v5 TRNG support
Date: Mon, 30 Nov 2026 13:02:48 +1100
Message-ID: <20261130020253.3574516-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds True Random Number Generator (TRNG) support for the
Allwinner Crypto Engine v5 on A523 and A733 SoCs. It also enables the
device on all supported A733 boards.

This series is rebased on linux-next (next-20261125) and builds on the
following unmerged prerequisite series:
- [PATCH v2] clk: sunxi-ng: a733: Keep SCP firmware bus clocks enabled
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
- [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
  https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
- [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
- [PATCH v8 0/5] regulator: Add X-Powers AXP318W PMIC support
  https://lore.kernel.org/r/20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com
- [PATCH v2 0/4] serial: 8250_dw: Allwinner A733 UART support
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
- [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
- [PATCH v2 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org

Tested on Xunlong OrangePi 4 Pro (/dev/hwrng).

Changes in v2:
- Move the driver from drivers/char/hw_random/ to
  drivers/crypto/allwinner/sun55i-ce/ (Andre Przywara).
- Rebase onto next-20261125 + A733 SoC DTSI v6 (&hosc, 4-cell GIC
  interrupts) and OrangePi 4 Pro v2.
- Enable Crypto Engine on Radxa Cubie A7A, Cubie A7S, and Cubie A7Z in
  addition to OrangePi 4 Pro.
- Add base-commit and prerequisite-patch-id footer and lore URLs.
- Link to v1: https://lore.kernel.org/r/20261125210532.695823-1-alastair@d-silva.org

Alastair D'Silva (4):
  dt-bindings: crypto: Add Allwinner A523/A733 Crypto Engine
  crypto: sun55i-ce - Add Allwinner CE v5 TRNG driver
  arm64: dts: allwinner: sun60i-a733: Add Crypto Engine node
  arm64: dts: allwinner: sun60i-a733: Enable Crypto Engine on boards

 .../crypto/allwinner,sun55i-a523-crypto.yaml  |  68 ++++
 MAINTAINERS                                   |   7 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |   4 +
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   |   4 +
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |   4 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  |   4 +
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  12 +
 drivers/crypto/allwinner/Kconfig              |  13 +
 drivers/crypto/allwinner/Makefile             |   1 +
 drivers/crypto/allwinner/sun55i-ce/Makefile   |   2 +
 .../allwinner/sun55i-ce/sun55i-ce-trng.c      | 377 ++++++++++++++++++
 11 files changed, 496 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml
 create mode 100644 drivers/crypto/allwinner/sun55i-ce/Makefile
 create mode 100644 drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c

base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: 85db03df3394cdcb2780a0da122a74b2c1fe220d
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: ef2f0344452092edb2221b93c44a3e82cb896a2d
prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
prerequisite-patch-id: 079d60101e1b9e5425458060314bde3e9cc2fe4c
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
-- 
2.53.0

