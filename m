Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380357;
	b=sp5UX5NlX96m9kSa6Vc8I8fND2RnJXmvvcLV5JwptRpIr9258hPZnSdkRrdlqMliLGxq
	 FWtVkdUVotrYoLoP9D0cpdC82Exw5Gf1PMUmm7Sdip7JmHr0ADT0mwdv43MqmSMEINS2e
	 fOB+K4W1DZWPJwFJgQEYrxBVwmrGxxLWCH4r/76DRj92utWijm0qzG1GGqUOypnobwNra
	 O1E/nakZgmCDAYZLNC3mg4ZdZ0+x5Vj+z3qSTCWACNrZ4WofMeoKhQSOXOSXcJxl7W+NV
	 HAbZuRSu+8qybYfmK9lKAhqFNiMNVTJ2OkzynGl74qspDmv4XlI8UO1J5Uzi+fpM6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
	b=FIF2gAopHymch6Rc19KaW2jG0ehLnZw/xBHF7D+fU1wHLY66G2UFiXDv+PyGi4lDzpzy
	 N5c0wFmyeuB4SwGi6XY+2cqXbkvJaBZqiYxOmoPO5shYFIFbHj/k/mlzzyj6Bx9AV4KVb
	 3GPp585ivBYwzIp0OYvLzxwJoQNhNEEQemeTjaQ2XHJDjn4l/eVPeqqX6/RP6zLPE8qlb
	 EpK/cjpDxEErtHGyp6NTDVKPtsBdo8AaYkhS667jbjk54rXQGrO19O0MK+5vdPnq1ggYb
	 JeBfzWtCBy8a75WZP3hVOubrGN8XLZMZE7qrJzXQ3G4xn1Mmm5UmAC3BOWUlgMWIsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E44606A333
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E44606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sc786VgR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c71feeeaso950151eec.0
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380356; x=1796985156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=sc786VgReqyhcQEIDUF5Q8hSdmptQE6phy5NSMZwAVAoEPG7+0Rc+2y6QYv6+oouZm
         ogA38ofj+wlAp3aIPVUZFONHkX+NrlsmbwBDGIddwG/2ViuGv+BmPgxFs5nY42F3vAfm
         Qp9KPo0Pu//b+IW5JrVb/dSnWrjxSuRjrvoscOwBRm9U6UPjrQ8QmAdbFdpo9s+nYiZr
         bS7+PnHbPyl7nPjYvKkrF6mfvNsL4lbCebmS6EpPrG0fcHstdnghWkSAjGjfHfHQFmF1
         6uC4njTEXoT3EffRGHjVPGTpECDXlFcZ39AeFG1UJsvwIyfHXvMr4RxmYyvYzLDAh+Zs
         qZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380356; x=1796985156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbFr/MLMx6/JLfic+kovAEBLQxYexi9qbdLF2VjJJIw=;
        b=M6lzPXJ85PgXxmW5ogcUzhr78y9ajrn/LJVJC1QwXJWcon0aJau253VMqMaHUF/DIk
         opKeYIJZw/meWhV46O1knfeCxh1YkFhePF0+cj14eA9IiuAB3ZAl3n5jJLgVM/1fk0Sd
         23Bweo+Iar/Dp6lIc5mJI3ccjZmbGaD+ACJ6aBdhFVN9QHywluKYAAPFZEEtxAp4KNU6
         GSmgjKvk/o8Cs3dP0cHJKsKjuPNSy0X+q1aie6S+Zqhbxe/RROAsxTBUPLzvUYlEhNCO
         MtOIr7pBhY6o8vB1zn2+5aB9sssRE1Bcb6u6vj1R8awEKTLGRs5tX8aq+6EXx0J9/B8G
         p9TA==
X-Forwarded-Encrypted: i=1; AL+hErGvuLcNQp1BdIl4tbRg6r4yXSPlcdQQKqTiTehDLQACFrJSmGREGzBLuIcS8upbc6uMJFwJnVv+nd0usB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qyimxV1wwVKHAbvlTN+x5sUjjo8S+/rANsU8H7lKlVcCL8jOt
	j74qjgBxk5otzmVziiE8NaGkWTarwUg6cM43+H2IZ5cwFTnna5kmbGea4DKjZklzPg==
X-Gm-Gg: AZFdTZe/qmcO1hZ32QYlDCO4LezG3oa2NpsTDLTnLDuZP943BgTbiCRj7kIdr4N/z9G
	SuRWn8uCQ4pC88Yj2s/TA3qF8LKBUNtSkRMmJq+gTfC+eBCshTZbHsEJXIQJEECx2UQFykRfCkc
	5Ba4/FoChx3pTmbW7z4jsOLr5Jm1m8OVc8pXca364FLrVvAbCvtvH8zpX/U1wGktNmaRUwsWn0G
	k+LmARmnjqJrWJTuljoSxv1Jm8ZjfHlXIK2VPpXzDHsUVqA3TSNjSsvaKpvHy5ZPIrhe0TYC1X4
	T2e8srbKbos6tku9gy2jwCkl2io4YEN4IFrOCAIjjILJK5ntXV2Liu/EWcHH2+UBR/fNhM9m8JK
	aZdHZxXn3ookAYmhfK6gtc0yg63fkzw+YjK6GUvhaiPsy/QbVwLqdqcEQDyrbkwc+t1XodmC2Xk
	PKaBAPkii8i5yPnJIzykMfzcgbp5Yl8Tou/vJrnaSwv/FfNb1/HsYnYyChjM8jGlepO7JKfWNL0
	BDGttQdWf30ZWVtCUIg98ISYYrz1gMGmyRfmBNex8dftwVrV7doQ3VVj1jm0IDUU5O2ZUssM8Yy
	7Nm4H7970hScOapHJ/loneTd12MZVEbPiHPyNPfbyw==
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr403054eec.17.1796380355647;
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:32:35 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:53 +0530
Subject: [PATCH v6 8/9] dt-bindings: beagle: Add BeagleConnect Freedom
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-8-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2828; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=Kz2HYty/9iD1vT4+YgvPrRWJHh3KHegwDXGgK59lkO8=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZih1CieeIlL4RhZOZNHuFbK7n2y7csoKH2Z
 F8ZLJBGzeCJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYgAKCRAFzvXHieVa
 dOUMEADRVFTxp4G3z649sUg3xsUxlFs7IX2mVlywa4V6wGNRL7QAQO/7mHZltOBsEyacAS2+Gdi
 TrFwLZo0kphSxI/pKeydmlcC1OXx3TCmv4PRbN0yGYYXuDUhnAfP8iP2f8cdv43eV6fu+W8/kLs
 1rzw9DOuRF9VsIjEF4AU/VrUAVRseMxGQOsHiKdaXbVWvMGXJxFc0bJFgMbdim2oV8WzA+TwUI2
 ILEjdydHJAuiUVuLawvFEfWKefo3RBcArW7twFLq47Y0CAtfEGtLoPwkOPA82x6PwI4kX/kuV3s
 oWzBElrmcgIWDRDAJ/BkBTKk+YrIj4zYCUF0FJQRrwZiBT4vg4qlEArEumSWnZtqjj2pw28obDe
 5LIjRkcxEtqM5ZJc/MGW4/NTgYPUlEuDQWGp4AldCDh4C+zp+bOorjfXatr5pQJ4/tzzzfGwdCo
 CdusfDWlOs6/DGu5MtzpZmOBSG0b6UDiigSidoCSryW7IxQqnh/6Qhbxw0Lt4fTg1bJiTNlmQXo
 fNJav4tIyan5G/BcFrRnLWiTnMMxbFUBdEggH1l+2RPUeWp/7wted81bzFOYUObS/DQ3odwJS05
 QEMhz/XZ2TWjxPUfFTXner/hsKodJ7g9sdkrJE+H/ANPeIexfCQORSX+wCnRd65Vf1Ob8HaCjDe
 Mr75lqxEZ63A6Jg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

Add devicetree bindings for the BeagleBoard.org BeagleConnect Freedom,
a wireless-enabled board based on the TI CC1352P7. The board exposes an
MCU that can be attached to a host over USB, UART, SPI or I2C, and is
described as a child node of the corresponding bus.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 .../beagle/beagle,beagleconnect-freedom.yaml       | 62 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
new file mode 100644
index 000000000000..81dfdace33e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/beagle/beagle,beagleconnect-freedom.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: BeagleBoard.org BeagleConnect Freedom
+
+description:
+  The BeagleBoard.org BeagleConnect Freedom board connected over USB, UART, SPI or I2C.
+
+maintainers:
+  - Ayush Singh <ayush@beagleboard.org>
+
+properties:
+  compatible:
+    const: beagle,beagleconnect-freedom
+
+  reg:
+    maxItems: 1
+
+  vbat-supply: true
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      required:
+        - reg
+    then:
+      $ref: /schemas/spi/spi-peripheral-props.yaml#
+    else:
+      $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+      properties:
+        current-speed:
+          default: 115200
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+      mcu {
+        compatible = "beagle,beagleconnect-freedom";
+        vbat-supply = <&vbat>;
+      };
+    };
+
+  - |
+    spi {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      mcu@0 {
+        compatible = "beagle,beagleconnect-freedom";
+        reg = <0>;
+        spi-max-frequency = <1000000>;
+        vbat-supply = <&vbat>;
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a5399350a59e..9e6ae43ee311 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11696,6 +11696,12 @@ L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
 S:	Maintained
 F:	drivers/greybus/gb_softsvc.rs
 
+GREYBUS UART NODE DRIVERS
+M:	Ayush Singh <ayush@beagleboard.org>
+L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom.yaml
+
 GREYBUS SUBSYSTEM
 M:	Johan Hovold <johan@kernel.org>
 M:	Alex Elder <elder@kernel.org>

-- 
2.56.1

