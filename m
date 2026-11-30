Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004207;
	b=wmBKFMRsfRK6v9gNrK0GH28ioflnyysya38VAeQOw1PGnlER0tVgUPglTDXlQOFQKn5N
	 qkXr7FhqS6PvesJhQcrJKjZhbGSXRJ6R7Dg0vDQAdNIrj45H/Dc6G7DXbnKhe5fNP8EOR
	 v/rfrTSNPijEhcDM+c4d0ZqiJg6XBxfAx7kBohKF+WavayJ+/X+R2cMmo2HLP+TTzSRyA
	 9hc53HCD0dSXZsUfeSfP70vvUvUQsqxuL7Lp7syI+0Go60g2PGSXHnmL2BDv2zlHydjiC
	 Y9o4wpc0OeyXQl9GLVW7tlbdcUuJE5pxARtcXsetmqdJOf3qRHBpftxF2LrF5eJpLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004207;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hb8V2X8s5is0p2GQiX9RJPopOFz83Yebr4TgjvHRw5w=;
	b=Iqgyxe1P5NQy4Wh6NICpG30A6kzSenvGcrYN/MCeUDG0MPp7UW5uGanSTSJz6Vbuq1Vf
	 XYZNsHVyEhwOGkQPNl/fHKwXxhayfwynEASynxVvLh4xEaydmsC1FGJbREB6xOlePIXki
	 4t/tITp6NPJEjA1vsGNTcs0tjokbMyD9zPwT5dLn1f9nQnkQG8xB+6YB9OeqCFN4oyibI
	 6ztx9r8MXCw5XL3pHp9yJgZ7k+gZL7mKzhDrzg6HWZUSN+MEaHxv3pO6xmVBV60KXeOwt
	 cT93S9wqudXqJJVq9W3h2Ak3Qag9u0AwvIq0722eaInUQwL6YDrx9ZG2XntUQo/PFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=TBTNHF4b;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8D0606A31D;
	Mon, 30 Nov 2026 02:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=TBTNHF4b
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 7CB9E4585C;
	Mon, 30 Nov 2026 13:03:16 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hb8V2X8s5is0p2GQiX9RJPopOFz83Yebr4TgjvHRw5w=;
	b=TBTNHF4b1d40+VZQr6UVIMJbiH0x9LrPpxcBpy6Z4+aD5hclwVIUGm277lFBGtHGmHo46v
	2ZaEflq+LzN4gH1r5wBNsMlAwF/rv0ENn/HdTzPS/8WndCivY9PACsahtqzg6L/nhylrar
	mCkfCtCPzbgb0WFinSjodU7uyPHDukCDHlQpSYaAcXs1xz2ZrFTgNMCGV7XOgit5gDux0L
	KfPC+GZ4tZoL6s6KegNO4/GOTMaSU9ioNkOhKXpHs4DGpGQqPxd/6xOwalSdaq/1xshOID
	tbw9uW334bPz9Oz4KU70rS5S/ABodWootHztsCPuTgCFn/3eQLK+DkyQBZW8AQ==
X-GPT-Reason: legitimate_personal_technical_communication: The
	email is a technical patch submission (Linux kernel style) regarding
	an "arm64" device tree node, which is a highly specific, non-commercial
	topic. The sender's domain (d-silva.org) perfectly matches the
	recipient's domain (d-silva.org), indicating a personal or professional
	correspondence between known parties. There are no phishing indicators,
	urgency/scare tactics, or suspicious links; the message content
	is purely functional and aligns with the technical nature of the
	"arm64" and "Allwinner A733 SoC" subject matter.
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
Subject: [PATCH v2 3/4] arm64: dts: allwinner: sun60i-a733: Add Crypto Engine node
Date: Mon, 30 Nov 2026 13:02:51 +1100
Message-ID: <20261130020253.3574516-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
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

Add the Crypto Engine v5 node to the Allwinner A733 SoC dtsi.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e062b08006da..bb0556ddee76 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -546,6 +546,18 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		ce: crypto@4603000 {
+			compatible = "allwinner,sun60i-a733-crypto",
+				     "allwinner,sun55i-a523-crypto";
+			reg = <0x04603000 0x1000>;
+			interrupts = <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_CE>, <&ccu CLK_CE>,
+				 <&ccu CLK_MBUS_CE>, <&hosc>;
+			clock-names = "bus", "mod", "ram", "trng";
+			resets = <&ccu RST_BUS_CE>;
+			status = "disabled";
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0

