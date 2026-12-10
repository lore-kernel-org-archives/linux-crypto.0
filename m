Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912516;
	b=fsgA/PQErI31XNQNioBOo+FMXyRME+L9nDvYM5glALVCd8E1+y9Wb0jP2weNtQ9DBdf+
	 9mLmLE1cqHDnMyPzi4VHuWGUxUdhSjLsX1+BmqZr6UKGyvuon0k5Wc06oOlJBjzhbPPHO
	 ugSKpMo4ps6107+U+PTWYfYnzp8HtVd6qcCiaupohqM40Cr3L4Y4rPIsTgxgW/vx4pht2
	 jxwIZo0QvAyRpmIi7ZilyIFuVkdDmHjw87ugUybOwgVS8fYDNI7++lL/U6B1qXz9DIHeL
	 HzqZtcDCc0YFJF3bFlyGj5UX5ElvDTJTH4xyuvs/oGYt30n202tYWT74n8pZyI+lRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
	b=C3anhcCkPgMVQCoM8/q7SElGDeMWxxBITe+nX0bWrV/rU9t1AMbYx+cmzWYxG/lqme4D
	 MJ9L+F80694a2L8NDLbIycXkVsfWcVUy7vkv8DFv6HEKIFnuMbAzXAgC2SmYIiwNAYO0v
	 +E8PjAsSR7NLsRoEQdW7jKmZCmzRiukao9EiUGTHYwk2HCoYh0vQJ1/G6tPYs2RyZSCl0
	 xiNGxUHQ1u/rJI7Qs2uvtc7Wefo7i52RwQcLa+JN6KQmuAgfT11WsAm80D1gBH4eapvlt
	 0R+WHJHYmnNZ4hdS5ztlbPeyXipfinYc5hFKDIhSS0EZ2pxRZvFGpncGshLS5an/5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E38btQUv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFC360A2607
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFC360A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E38btQUv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15270065e9.0
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912513; x=1797517313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=E38btQUv5mZNuv9bRfFR4P2cOM+C48NC5t3lQ8m9yK2AZ3g34mRmOhDR1vGxe9MdN6
         QvYFMkzJ7C7LJt7neNbDH7lXTiPErq/8EKZlUCq+l7rFNzrHp6+niYfQS56zIbOe6SxA
         Zea0SmuC7xslFSB36xxZwe3iw3NDhy/6Xj0OQZu0AWi6br45V4Gmrx1UK+ZUpJgkbQQt
         mVQAuoDfMmmzU+Fe38iiDJ36OSmvxD4e5jgcGtzVgZYO54x9T2Jx3EICi/wzL8idhmKa
         0Ikv8K5q2eIXruA6LF/iBjWoQb+2NUwwpYAeP2g4Io72s0oVPiu4zWjN8LW2yqn5G6fV
         FCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912514; x=1797517314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=wWYMa68elt0Ipfi4dBpisXtAddENHOXk3Y9KqgWWdoAUWjfL7X8QsJvkL2xdzfb7jN
         CrRePb398pXrhbkxqdd+Gr3q87xUuhW/xvL1xorMiMnvtjNwLetjmssSdGX1DPYFA0oL
         XoYImxvYAd8bLHaTS7Tp4zgeWLSLdd0J4kpZXButyO3v4Z8XQdcbBs3/hNWlDP8/2ynI
         QJyoIXQ2JACgbk3c9mYL3K3zTmoRqJI1oS257XYbDKk6HYIooOgqzfSXtmfVX4pBGS+m
         OJ4iYOKNzn/yg5ZykaLPZM4f+DBRtSc9YNiLTlWjDSSij3jL/6C4KZAsg59HCG4PaGDZ
         4W/Q==
X-Forwarded-Encrypted: i=1; AL+hErGf+s1jz2l1011g2PqfAYLvyHv9eKNVaKQrDmmhE8RLbqugVYI0KDwAOSjzyK5WkJv+s/AjLYVvSJXcxDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NPBMkCl9dIzthFhwNQkhC/KacAyo1PwRuqkW55pygfUHHUiL+
	7GZOrdkKEwBq8L8c3fugnvcIRZ+0g/geyyxm4LZBxWf2YhTHo6siM0FR
X-Gm-Gg: AZFdTZclZ9TrBepzU9wTlVuDxlqOjBNOoNipS+8/T5kqzx5JyhbRokJ/7qekTyI9bT+
	qw/z3y26Mec4HZe/aQCoyw0WlZglI1tU70WoTGzUTAnQfsA5VLz0umhDwFDrpri3ZaPIWgA09ED
	VmD2/x052K3ulzWfs6uv9QdMP2hWx1YOHtdsJpHlAveiE3Qp6Y8eSBBy/2vlwgCKwHrRoi1ZJL5
	szuW/tl28RHevUq+oVl69+M2xTVCoNYBirDELuyGbWlmCimbVIALZp1BEBWuwlj1XLyuv0MMuV8
	LZeD8EGGzSOgRNMkll0cIdvU4OMaW8dt54UAm9+Agx+8ey6ZNWsiwsyVLS6QeYChaE5FNZlKQDM
	Fd143+vDjeyl45Elr7iIJEO4xlmGcXBqhW9rnVvXqpQ/qtF8Zl+xb/OtjBCmtMs+8pga4RuDImZ
	oJD8pwuv7Z0hS7TYoKU5/R1hWObNE+o1WMBE2GqsLrFu2in94gK/ZKju+V3UlNVn5PexCgR9A8i
	5bQ6Dl3ig2rX9CaLUUzrkOs7d5BkMVD++JR7knmZCKZFQ8ywOn+wwzclr4HqqM5t5T17BCvai5E
	tBblAwgizDVzwWab3cK5j+xOrB1Wma5uZOEuYa5U7aDWR4sOyBAGkf6RfNqD9T6aP87lwQ9Sr1A
	z
X-Received: by 2002:a05:600c:3e0c:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bc0ed141aamr115134425e9.11.1796912513549;
        Thu, 10 Dec 2026 06:21:53 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:52 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:50 +0000
Subject: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=8134;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=MUbN6TsYNMzwTU43dtqhIt9vDN94ULaGUwfoRoPWYc0=;
 b=MIyTb6zolMVE47x7R9ogGx/6m6CatRf9OBuKTLWQ7d1XKnbqLckFSkI7xriueZLNRcchU0/OB
 R4G9Io7rpqPDaeq6EaLBrRAANVRgvAjxrsRQeLLFTXZVdb4X4rfJj8U
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the device tree for the Samsung Galaxy XR headset, which is based on
the Qualcomm Halliday SoC (SXR2250P).

Supported so far: the PMICs and their regulators, the power and volume
down keys, USB in high-speed peripheral mode and UFS storage.

The vendor firmware has separate device trees for rev22 and rev25.
They differ in hardware that is not described here yet: the display
panels, their supplies and the DMIC drive strength. So the two .dts
files only set the model and the compatible for now, and the rest is
in halliday-samsung-xrvst2.dtsi.

Tested on a headset with board id 24, which gets rev22. The rev25 one
is not tested on hardware.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |  13 ++
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |  13 ++
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     | 214 +++++++++++++++++++++
 4 files changed, 242 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..b6851fd4c0dd 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -27,6 +27,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-omnibook-ultra-kg0xxx.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev22.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev25.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830.dtb
 
 hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
new file mode 100644
index 000000000000..10d34ed9b264
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 22)";
+	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
new file mode 100644
index 000000000000..0d022c2ec125
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 25)";
+	compatible = "samsung,xrvst2-rev25", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
new file mode 100644
index 000000000000..cc225c78016d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+#define PMK8550VE_SID 5
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "halliday.dtsi"
+#include "pm7550.dtsi"
+#include "pm8550ve.dtsi"
+#include "pm8550vs.dtsi"
+#include "pmk8550.dtsi"
+
+/delete-node/ &adsp_mem;
+/delete-node/ &cdsp_mem;
+/delete-node/ &video_mem;
+
+/ {
+	chassis-type = "headset";
+
+	reserved-memory {
+		video_mem: video-region@87c00000 {
+			reg = <0x0 0x87c00000 0x0 0x700000>;
+			no-map;
+		};
+
+		adsp_mem: adsp-region@88300000 {
+			reg = <0x0 0x88300000 0x0 0x3400000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp-region@8b700000 {
+			reg = <0x0 0x8b700000 0x0 0xf00000>;
+			no-map;
+		};
+
+		sec_xbl_ramdump_mem: sec-xbl-ramdump-region@a7d00000 {
+			reg = <0x0 0xa7d00000 0x0 0x300000>;
+			no-map;
+		};
+
+		uh_heap_mem: uh-heap-region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x40000>;
+			no-map;
+		};
+
+		uh_guest_mem: uh-guest-region@b1000000 {
+			reg = <0x0 0xb1000000 0x0 0x1e00000>;
+			no-map;
+		};
+
+		splash_mem: splash-region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x7e90000>;
+			no-map;
+		};
+
+		sec_debug_pool_mem: sec-debug-pool-region@800100000 {
+			reg = <0x8 0x00100000 0x0 0xff000>;
+			no-map;
+		};
+
+		sec_debug_log_mem: sec-debug-log-region@8001ff000 {
+			reg = <0x8 0x001ff000 0x0 0x901000>;
+			no-map;
+		};
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm7550-rpmh-regulators";
+		qcom,pmic-id = "b";
+
+		vreg_l1b_0p912: ldo1 {
+			regulator-name = "vreg_l1b_0p912";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3b_1p2: ldo3 {
+			regulator-name = "vreg_l3b_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10b_1p8: ldo10 {
+			regulator-name = "vreg_l10b_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l13b_2p504: ldo13 {
+			regulator-name = "vreg_l13b_2p504";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l15b_3p072: ldo15 {
+			regulator-name = "vreg_l15b_3p072";
+			regulator-min-microvolt = <3072000>;
+			regulator-max-microvolt = <3072000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "c";
+
+		vreg_l2c_1p2: ldo2 {
+			regulator-name = "vreg_l2c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-2 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-3 {
+		compatible = "qcom,pm8550ve-rpmh-regulators";
+		qcom,pmic-id = "f";
+
+		vreg_l2f_0p88: ldo2 {
+			regulator-name = "vreg_l2f_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&gcc {
+	vdda-refgen-0p9-supply = <&vreg_l2f_0p88>;
+	vdda-refgen-1p2-supply = <&vreg_l2c_1p2>;
+};
+
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pon_pwrkey {
+	status = "okay";
+};
+
+&pon_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&sleep_clk {
+	clock-frequency = <32764>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 224 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l13b_2p504>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l3b_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l2f_0p88>;
+	vdda-pll-supply = <&vreg_l2c_1p2>;
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	qcom,select-utmi-as-pipe-clk;
+
+	status = "okay";
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l1d_0p88>;
+	vdda18-supply = <&vreg_l10b_1p8>;
+	vdda33-supply = <&vreg_l15b_3p072>;
+
+	status = "okay";
+};
+
+&xo_board {
+	clock-frequency = <76800000>;
+};

-- 
2.56.1

