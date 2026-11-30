Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004220;
	b=n35tzhYVB7HltyfVHbBaYYHM2dnTmnkNMmnCIR3Gfn22qyyzzQuiOVenGLu3dAyIADmM
	 9cuXcamGsINDxToe0lD0ZJ+FTaXGpJMONevsfHdie8+seX0rwCA8chgN2TE0nZai5jKxe
	 +FFauH6G1bJn3rsY4GvmpLkto6tf/OPAjA4FXnC9mnKwDZLWmuT9zMnUCplDUNo8bB2+H
	 u7TRELX1wqpZieasraCZZxmPeUk7duw1CxFL/NerF9nDch6s47z7gEkYR89pULCbs3BRN
	 RApLeBasn84e+35/4a7j8NAMepMgnYmPInD8nDcHm1Ys8oHLzTUMnoBFd/y3p3vJnLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004220;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=;
	b=ZtYmNNOKrcLHbQTDcffJuGFqZ52Nl0ydYToTX9Iojn3Y18Ru7gLNZFE0l7v6/XJNcmZv
	 OmI5ThsLQJ4TjxKY5LiqjzajbAASQiNu6rCDBeRWLtuCq/HqCrjrYEQg3TkC9EBS5MXCl
	 qVknblvSO1vTemuv12gt/5wmKAlCg3vx7od1iR5+fzvRxgjLaHJ49k1XzQdxVnfJ1390V
	 1V4oCGOrb4LdtXM6gX1I5hEbTxy3jUUkKXJc+aRlnybZFj+/WjdFj0chX5dByfe/SapOy
	 s7jYrLlArAL8Hx7vdFsrFTo3jsRrq43ugyB+BVxKszuMpxnUSnlSNuLkxCAJr7Ijd/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=L588JsMf;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11525606A32C;
	Mon, 30 Nov 2026 02:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11525606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=L588JsMf
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5B0FB4585A;
	Mon, 30 Nov 2026 13:03:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=;
	b=L588JsMfpeVKiZqYhObtaZUZRz/bBm9VLifTrUNhjUGGAav+ABpDIgDbiDwNAboZHPmPDY
	kIW4J6b+HNAFX+YAOiuIlsMnAiBhqz/Is9aZ8EsezSIJ9v4PTtYzwLI8wnWKKHMF8dNmxt
	1fDzI+SXydi4llkY2DZWJgPvipgTjDWiszf60mnEdcNA+2OITNhDfjeY6q1/xy/DJVwl9d
	QndcTDxns17sNP7UU1XDAmbyLv48CEd0hSGdsdZCIawwXvsnfo2a2t5HRyosBq5w2PJjrE
	IrGsIy7B5zi5mWq4ISLIb2W79G7nOvmULKhp6gFPStg0M3EwJGCHOGq0G9ah9w==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The intended mailbox (alastair@d-silva.org) aligns
	perfectly with the sender's identity (alastair@d-silva.org) and
	the content is a technical patch description for a hardware project.
	There are no indicators of phishing, no urgency or fear tactics,
	and the lack of URLs is consistent with a standard developer mailing
	list or technical commit message.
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
Subject: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable Crypto Engine
Date: Mon, 30 Nov 2026 13:02:53 +1100
Message-ID: <20261130020253.3574516-6-alastair@d-silva.org>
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

Enable the Crypto Engine TRNG on the Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index df70967264ed..f63fe124d108 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -27,6 +27,10 @@ memory@40000000 {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &mmc0 {
 	vmmc-supply = <&reg_dldo1>;
 	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
-- 
2.53.0

