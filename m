Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206251;
	b=GEyYUqpcYGIjYAjzbeqxD9u/arKsaRK74YesmhnMoGe5pfi+IDLmg7IvLoTn0YjVon3N
	 0uTQSKPuyWkhTSpCBt2GtYAy1DrQVVUHMQ6g7MmVV/VhAYpf1T0Av65FN3Z8kvVPXhs27
	 ABPSb9yTDRAP/oJBN0kp4BWOgAsJLW3psXkfOyCE4lkbO9HSVmwL6QfGosUJ+qkC97Jea
	 oR7Zh2Qx1KoMSMhT9fVUQo1Szf1CuKEz8tzcyeZRfTKFI+3rHsPplUai+s6nfRB17wySa
	 3o4sliBKZl7XM2Zdayz8SL3ZlbAx9BqV6d/aCHcdVnDV/oW0oBH2iJjd3Au77YqVn5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
	b=LHuGRoTEpy9XmTSFAggsOr0NEBqgQ/rFZWhtIfD9Ups1OKSCtKvYsUR7jGyhB7TlRWe/
	 fgcVEqs+cEGZuQ8SwYOpl1m2xc9qiGTDG9OBIXsrlLG1g0dfjMmWfzH8EFc9bIILRnbGd
	 5W1zl9Id7rJVztskQ+BPPenfb/DHkabK3+uYxgYgBwnDHgqpN6ozm4/6tdDCAI4BJgdyI
	 PIfI1YsKPG/YFjRr3uXan1GxedPWJs7Ze5qzIZtLn4I7d50EWD0vFf01N8SOUPKXi89zD
	 sXWHNorHTZ+1zg+7EgnFaoMMkdn1uVE7bPxEUgcSBhhEP+age8oVZrWp3+4ORJqG7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E5F606A329
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7002482f8f.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206250; x=1796811050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=NiAxtevRh2inW3ty+snErn38eDpvEdYiOaNHzaFIwsicBYzfXupvL4Ed45pdBYVy0w
         g/HdA4pV2hRL6yKj//VJ+4CwjjGwBUP3IKzm6do4kIUjAUeGlCo2TSCo/TGss/KiJa9r
         TMCse35mdNel9EUV0tjT7hb/C0CCHxI+lQgd/Z3nfPOLUZ2tVMEGPZrvF20mUzH50jiM
         s7BgCbxlQiEPiEwH/OPEuxJb1gDAv/32L/IKeFQUWfEenhARMruUo73BOh4eCdndqnEL
         wO8pV9WPDHZrYgtAOpTEtB8onXaJ6dxEtq9ebWO7fZyqTX5Qol/D8E357dizud+XKzcE
         Nc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206250; x=1796811050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=Za350JmiNcHTo+FDqAwYrvncU0r+DntWhXEZ9076Dof4aZcgLLIWSP+uvnyHFMPBHe
         GUeY3cqLuLgmpcsSOgTZlCPN60IXiFYXdywen67vA1L+IbE915j9qs66vkg75tA7DU5O
         6wJgG3WP8ry5rnlfziBndEM57SLYyg+bZniUMFx+yC6ZL1yEvbFWbM6gguFWnjYjS0BE
         EJj0tLICmnXKuhbnyffo/f70d6lZazlGDIONVG8yCWYFZ1/hM9L4bO2ixOoQKKfe38Ph
         RET6NLjaWBeq5kF7Ult7YO61NAcYR2ymcSDYZB0P/UfKY5NDygO+UOrbN5HFgb7amfWg
         B/fw==
X-Gm-Message-State: APuU4Z/rbJoNqGYmrTVmBXfJkanFvuaFpJ9N7w5IfsFlohXr5wxM31Oo
	Jr4krg0gSm2L5IB18IKZi/4ACNQ2x25cqNFHQPLg4WkPanhpVB3QiYJ0
X-Gm-Gg: AZFdTZfQWdy6lHopMqPO3XXVKTPm67oiG/LaT2crQ44rF1LxrAqZ2LLgno7/rjBkv8+
	DaQakokqlWYvKxO+0GGSEyAzORx0nRLikwulAyZMC3B6w33JheOUvgUygsSgJAVbQjZrbQ1Xw+a
	9g2+z9ZijWLIpgRmd/SqWWEJSHk5vxb7bNvYD2s4yT1fxgrjI47aTxb5htyZvPXtGehqtWmiHoP
	pX6wZbUifZLp4HXvyaae5jm2PVoSUPBX/2c0/EfpvrK/h6Tgd6EgSstIOHX1J8ZywER+IQSS6Lq
	iVeepYVK6w2LNblOpW60LWa3WhdtgdVjwOI+dfZLXiABuDBBo4uslWCm2pX54HNb/t7m/eBf55z
	Bech+Z5JN0vP5xvU34MiLBgkemBQacP2THuKMtihNGDvvYVzoeXDvgcj7tO1uSu7v2bZ/j2HkV4
	n5sLT+lzTtldVxQMjZEcI9rbNFiBW6oIbJ8wEvqZVQvwoP3YTcIijcozzvdcypm4qZkyU/Epiw9
	SNkQSnvWVg+Uu9OUS3c2uF1wYBvKOCuGKS73qbuTEyS9ASFJHt0ItBfgXj+0yidOnOW9Xu8pd4i
	1IooOS7pAjIwv9UbUv3QgCKaiR2aBu3/X6AmzE3DeG5HIw==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr952199365e9.5.1796206249826;
        Wed, 02 Dec 2026 02:10:49 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:48 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 24/35] arm64: dts: amlogic: g12: add crypto node
Date: Wed,  2 Dec 2026 11:10:25 +0100
Message-ID: <20261202101036.116145-4-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic G12-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..df1383f86366 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1742,6 +1742,13 @@ internal_ephy: ethernet-phy@8 {
 					};
 				};
 			};
+
+			crypto: crypto@3e000 {
+				compatible = "amlogic,g12a-crypto";
+				reg = <0x0 0x3e000 0x0 0x48>;
+				interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc CLKID_CLK81>;
+			};
 		};
 
 		aobus: bus@ff800000 {
-- 
2.47.3

