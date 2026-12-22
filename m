Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911977;
	b=NQZgtIyfVYajWXk4XVCHMm89M2sH94Pkyw/2bowywf36hUNDtvpOzhK8jquOUFyZoREU
	 euB2GMv4ra87plFm6YGwBZFlAhrGxdLNHs9Kp4zr72HfDOMeoOZBX3PpCjdt5b8xE+RDZ
	 sGi3jI5a9c+XTCzoTuCfULbaseBoNrzJ58pgVskrgQUo+PwEzJgPiT1o8bFpk2RZWvCLm
	 lksMbCGQw7W6k6m+HI3YU53vidu5lJ4nmAivnuuucOq8Dmz9zbkpzgGur6mExPwywqmJK
	 RV305igW6A/pw6F8b0lOR7PbEwUTcqaSSd5ZkDKxmuEbHlbmnq8bGmLCgtlzf2+7ttg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911977;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=fG5q6PVx6/p0PLVhqfW2GQERRHBLHZagqARSALadaPg=;
	b=R4wECI+aX+ewagU4rDLQ8nbP8eFC8bE/OEVdL+xQdXHzBp3eeELTIz2lqT+BymSvbArO
	 xBQkdQyGTLfiKtoeHgnMbqXBXt1merI6rg6LPZESIuzpm6mrVn6hoeVmdxd4b/enQF93u
	 nmrMNtUkd7RTRciJm6oQHkoQIyKbJHPlgnWY3tj5wviuv0cAVoTSwej7gEuw2UT9n14FG
	 mLX721voTieNNBvnkSx4o5AAeV3SVKY2bxjyrmx+ZAJDHzjAs+Tbuobv+bK2Ot8mtP0Cp
	 N8IYQ1wcvi3BSF9DOQjicF77qkOldtF7f5NJn3xyev4QFLvDQmnxR8IUQBVPDF2AsdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=TahsWNuo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46669606A6BC;
	Tue, 22 Dec 2026 03:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46669606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=TahsWNuo
ARC-Seal: i=1; a=rsa-sha256; t=1797911913; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Mp7BgKkbhfQJv2GgOZfHw3aSQ2sP9hhSfREbSwpmnXdfNyj8Qrt5kzy2vgxhf3+QF+FpKQFKhL1Xq2fT4c3h4sMvV5Y53qyM/BIH/kdHrTdz5rUxQWU50mCCceJ/Am6S+omEjAzmCgG4UhZj0eXYvZUoT4Vk2dsjspt4yhUZ2g8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911913; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fG5q6PVx6/p0PLVhqfW2GQERRHBLHZagqARSALadaPg=; 
	b=dPuHMPVjnZtwk2PAHXqqXDgSAduAYsElQ4fsy5hYYctyqhimwa/VMmWULgXQFPIHh3ZxVx2YBPZofnVu9M8zMrTJj8EAOCpgqRQqVKyzIh061MF4ttqDDu4nEEkToEMKmPurs8kEaE0CPfkeaI184FTfvk/3u6XKSByVvrErOoA=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=TahsWNuoFDrfB8IXbs9LTr2hEsQEU52ahQ0DVlRkeU1HmKBV4E6YHewG8R+HSHvUTbL4kEiZANqO8SbJex1wtxv+M1lIwxEd3OchUeJBRrghI4RqI1HEJolfLQ1xffmY8PYtFUvQz0bLmF0XVuqjp6tuRN75ULmZpU+YNjnNtB0=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=fG5q6PVx6/p0PLVhqfW2GQERRHBLHZagqARSALadaPg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911911126919.6249331860016;
	Tue, 22 Dec 2026 09:28:31 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:08 +0000
Subject: [PATCH v4 08/21] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-8-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Temperature Sensor (TSENS) on the Camano SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..35e2fb8eff73 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -55,6 +55,7 @@ properties:
       - description: v2 of TSENS
         items:
           - enum:
+              - qcom,camano-tsens
               - qcom,eliza-tsens
               - qcom,glymur-tsens
               - qcom,halliday-tsens

-- 
2.56.1

