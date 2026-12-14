Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246505;
	b=p+pAuICaBULNtQCcmzElj70Gd8+ZdnyG2N6NaayCu/rNs+3fbmPoH3dN+8ocZiFpoRWP
	 /cWVAMQJouYmuxGSe4zyhhwxJjo7F6K4S4yM/4jfTmTcKurtPAkzjRiQEpMFSO9xm8jpz
	 HFa0pcHjrgHg6WBseQeYZeQ9NRDx8yzTOOEfpPhx+WmdUXuSZG2ufueklQeGODMM6qk84
	 K4TAmuJO05aSPN/1tvSQ9F1U68Y92sS7dsOm+ufPPF98dzFSWnNQz4lRK5QsvnwvJs5+h
	 ljhCEC4LUW8ejSBx+PtAiexMs9wwHRl57H0jmOgh3LIifN+f3wnS7vdojt8LJHIzUeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246505;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Qp1AP7srYMgP62ZbWMBLE2fnl7Y8GzC1xZyYvkn+cM0=;
	b=AUx4WcXjm58aPN2G7F/olc/1InlVOvHaJUKxNNNA5PiRbxDUisuSVjXgJ/iqW4lLnLBI
	 2aTn4Jl6hQPg3DorbFCM5++99b8w7gQCcT/Q70I6Dw0v3TJnRaKi+EaLp5BHsS28nuRbB
	 kKNDHAAlII51NMTRKr6QpscUAiEVBpI0lDKp8ooV+QseTNNdebcK10h9DDUUuUQaREBOP
	 zmDdNfvlhA6C0mrkw9oKXEAk4+5Q0gyjhplw9iSpBdvTNLoKQubf/lR4CgYN1u1pmqEg5
	 l9/w5rpnyZCYUCWp8ymHoqT8Jj0ti4pFkl6YVyNlb4xrG48bu+uHJEJDBFw2OrqKrPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="LfN3rB/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDBA606A6AC;
	Mon, 14 Dec 2026 11:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDBA606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=LfN3rB/S
ARC-Seal: i=1; a=rsa-sha256; t=1797246406; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ODpPEKzoQNgGNFitmPmpG/+oU5e8jhq1hZiPiUXdil5uKJZ90UMD9E1eTwrtLEZ2vqdnuuli7b5YKza1IAmH0iTkkrBFydjQxwpy4sZtbIrfaewO/UtfsmsWOPn3JesO5tmt3jRe4Ic0bq0FigPFyfD18gjc2udT9Fdw4Gyd1ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246406; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Qp1AP7srYMgP62ZbWMBLE2fnl7Y8GzC1xZyYvkn+cM0=; 
	b=C3joyK+KdEEFNc7AZpzhFUhfDhmPJtIGg85s0EMU2OVhMxjwqV3R8h7NrnsdZpH9zeTeC5LyBg5R6mNzZkhOnFoYr/9Jrs2r2Ed+dmFzq84rontUgndNbc5eOOLMiOW+Z5SGmDuGRGFoY+i2VYFRu6e/aSKPBz/A6MskscHMFTk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=LfN3rB/SDcrsta5s+l3d6X1/NcPU9STL7Ye046o7NB162cpv7dnSZIzWB/RPA6FGNuYceympqvZc8aVKtnB38vcfPy6lAWvfyFrPdKJ4J+AqRlZJlJt8/w1K02bRPO3qB04x2M4HHatqfGjSam/seQJJjrpHJcsCyhkWrTNcU14=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Qp1AP7srYMgP62ZbWMBLE2fnl7Y8GzC1xZyYvkn+cM0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246403527581.0571212736583;
	Mon, 14 Dec 2026 16:36:43 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:26 +0000
Subject: [PATCH v2 08/22] dt-bindings: thermal: qcom-tsens: document the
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-8-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Temperature Sensor (TSENS) on the Camano SoC.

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

