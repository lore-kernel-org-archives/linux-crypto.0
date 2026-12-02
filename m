Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206047;
	b=QRTnDH62EPvGg9RPnnWmL/1snyirbbucD5XLHATij4z/CxVaUj1JvEQW4VI54uocto1z
	 hp4UHPfckcmS5oVYrEelpAcLzQpjq4ISgiiQ2ZyuhhZ6prqcumvsR+kOYgPHPNIrQaxKJ
	 aLQWo/3GAZaW4aa2lx/LOAYVtEBTjyWP+YG58hefCBGEBB7npgF3oICLfI+YbZIt43Ibb
	 sIiAsY/u8hM2PchIJ7bEhhLFrSNQNURmUSDmpQ9fKu2y5+Qf6Huc3nJb8Mtwt1p9oc28E
	 l1xEAq38ZKIQ0wJ9ETFYhY7/Vu0Q8Qi3MRAbn2hcDdgw+DmVDCc9hzmjC4LIxzSZouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
	b=eNvTSl+AEYipkshV0E/hbBh3Tuj1Sajepo9S0wzgC6sZbF7fCR4n/nbhmiBZFSHZh9Rp
	 MSy8f6q+PAX2N0knJ7ftS5pMAqR7l2rbxCItU7Lg4dHkeTFG1Hnk56npjBvF0n/h0FWEw
	 7HAAMVovnO9/g/BpB5bzYgkOkqpnCeR5k6BG6jFBQXsVkERxYPhSoqBIV+B98JFg0pt3E
	 /KcH7doGUD9gakmkb7Ks+42dbhC+6r6fC6MFT8j0n4D+tJqpovyZQIlmArBXPGIChJOHn
	 5aLioPAkl8k2kz+Hy7RsS/4XlHQihn8kn2NwgyMZ5GGX9q42vzQtpKNCZYZim/u4Vuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6DD606A33A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6DD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c40e30c26a4so2379862666b.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206045; x=1796810845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=X+rtnOpOGstzqZA1WzxCWkSJ340hjcm1b4zoIUMXHpU76NQy8qoHBMMDIt5L6sIeBU
         BIdTvqoNLNUhxao/60e/QZ7OFk4WpWV7cAAuI158pFQRhjIe4npNjjd/fo0KVYOstdir
         qQMuSOqTgKH3gm0XBxXzgPH2U+HM1t7rZ46Q/kP1khY1itoIjPPjySqKsNjV9/HrkPMJ
         6jgnunb6d06JQ18ZsSqu7spJG/w0ntjcFDPXWlvBgynuCnb4tS5EmQsXtqiNLw9oLw6F
         Q8+WFiUKoGj0uM2pLkvGBoLNird65LhFCBQVT9PMBPJIbKZu62CcDalgEJ56MdC9I/Dj
         IIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206045; x=1796810845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=L57RxY9mtCYefiVX3xLae3TuEYYZSITceKwwghKszB2Z2ySggsoNOgoBd6sVZn4GCG
         R37MFrP9bZAmnCrP+k2UeQKR6qd+YeA3UhAHDpOpX3sBJxzDqsw5H0hY1CUv1CG4D7uj
         uB8NCwaWD1/LG6JNnQ2afpIG5+1zlH19hHvX3DHUsodiZ4uXMTVyoaGeG/NoU3fPlmfo
         DJ7rSjxpGJwRAu37KHPStEgVAJjTRWLu3dBqKongelCIfxc9ibp5177n1/nQF/4qkHQi
         fK8biRnhW2XHQvWca8Yvwft3djQpCopzffDbvywmY1dR4kCM/ZWDFopy+0JxWA9g0b/f
         4xsw==
X-Gm-Message-State: APuU4Z+jZBu+/hrCDFGrlfGPWggHqBJ9r4VyetN7RXRt6aAZ8ZFHj+9K
	O6WfApt5bIIe3TzDs1j69HivX5tQeHI1qS4lXpDiqNfxmFO9CrLRXnd1
X-Gm-Gg: AZFdTZe0eDj5Zz/LdMJWpsEdkdxFlZGNUUrzeOYVNlryOIMkfJy+WC4nwx4MbQ0bNdW
	4XyuJXdbZXyF6vG41yNoErQRI2TE89HajHvE4hrX6CPn7nk2g2K6B5niMZtwkOnCrPfHR6RFYnk
	40KRtetsSXM2AeBYvkQtSFwdcPdZ5zAEHv6ya9TLlAcHpE6t1Ys7hnKMFAPnWDsbn9wZBvr6v1f
	Ok9oXvK9kcZjYpqHRCAgaeb3M3CI2PGejlLke5Mx+wGV5GrYCDkamJNlYAFWTaqqIPxuoKqmlYv
	fm1uf2YTYCmVD9fHK5D8UwpksbbzqNP5QjNuLCFSJ+UDq4rYQex+9Tm/DC99tb7dJjR37LdQv5u
	JNHv2ggQYEonz1y+QfyFC+LX7QL1c7vECDaNshFr/rT8pWlwhUFu84tr59zU+S9iApsS8BhJfj2
	o0C1vB5hgBeoob3T/dqDxqiPMSB1m7VaMac/Ep4DVCwvgwuZSI6PCRxZvVIs3PKrXnuviVzdpR6
	IMnUGs2neqk6tTUD+cT8PzrAi7Y7M55k/kCuUDYqPZj7iZKcxIPkrJATm9EWrqKcj6AzdfFZOlu
	wV/EaqG9m+D/zTNwqRzLUlAbB9+7FHl+/Z3RDmCk3xnPNKanSkhyAKo89QG/XwLnVx4=
X-Received: by 2002:a17:907:7b8c:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c51317e487bmr3186028466b.5.1796206045011;
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:24 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines
Date: Wed,  2 Dec 2026 11:06:40 +0100
Message-ID: <20261202100714.115460-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
field from schema: name "blkmv" is invalid and "clk81" is confusing
and sounds like something global.

Also, GXL crypto IP isn't connected to the second interrupt line.
This binding is useless, there are no users of this line.
We must remove it from dt-bindings.

Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../devicetree/bindings/crypto/amlogic,gxl-crypto.yaml | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index 948e11ebe4ee..fdc39797a2a9 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -20,20 +20,15 @@ properties:
   interrupts:
     items:
       - description: Interrupt for flow 0
-      - description: Interrupt for flow 1
 
   clocks:
     maxItems: 1
 
-  clock-names:
-    const: blkmv
-
 required:
   - compatible
   - reg
   - interrupts
   - clocks
-  - clock-names
 
 additionalProperties: false
 
@@ -46,7 +41,6 @@ examples:
     crypto: crypto-engine@c883e000 {
         compatible = "amlogic,gxl-crypto";
         reg = <0xc883e000 0x36>;
-        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-        clocks = <&clkc CLKID_BLKMV>;
-        clock-names = "blkmv";
+        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc CLKID_CLK81>;
     };
-- 
2.47.3

