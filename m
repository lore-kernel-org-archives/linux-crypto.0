Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596794;
	b=KGnx+2wNZXOWVJpwRK5u/JzwvOxOHq5loGw1GNNj6uLTKH73HZuiq4M+1R6v212t5lpr
	 XT9zVR3MklNmyTjZpqgyyZoQK1uqEQTYzoa4nWcPypa6d7NV/PRDhboTP9SOqiX0xCGaX
	 NmH1mEN9hBiqARbERp7ePkKetiIp+mgAo8P0YNREwc+41qF2QNa4TYv4v+3/6K4Srw9/m
	 iWtEc7DAMUSimGBywUUfFsTYj4FXJcTn6t6aQUV+IlF86mleBzsu4Hx8dJT4o2V7zyb1T
	 9FwEbrwXaFOmsgyJ3pzw18ogV8tko/DkNcFFnVe651Lsd23tffz77sNhJCKkLNgRtdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596794;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=;
	b=oNGCqJQ4EXUOhXZOTOn/w74xjaomMPfoZUOGirnTZRAraLF70MOXpPeNytaKfCLWG8KE
	 DHb0/Iw9JgmDDIoBV0Uz0oqW2B/mMPcBJECuyPgZrtJyzDWyErSEUqCn5Qc922kmgsYw8
	 hVKUJBsrkLeHw3nOIcDdoSv/f2DcdvvNAi17uu4b3bjuG/zEAA43XIbb+0bnN+ZbS2FPU
	 f2bXsdW9Ui5QGqTIXXV4R/Vwy+gsxQfiDpvEmkDJiD4OoaH5S1YTZJE3O7qb4gRGOibMk
	 5g3VwFcCZDG4n2EMhGAgrpKuRVSnaprp87DT9iZVq6AEcYKs1U7VzsE0EGpjpwCUfqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QyG6D+C4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DDB60A2626;
	Fri, 18 Dec 2026 12:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DDB60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QyG6D+C4
ARC-Seal: i=1; a=rsa-sha256; t=1797596730; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=U54FWBZDsIpv8wD+x1HiubiLKr18Jm41Dfsjerwb+M28N55ZElbke/sPrmnnk31W54khxVzih/QTrCm4VUMOgaVTguqcu2KOtBwxb33OfcWgkJhqMp6y9keheRujBE88MapTDNc+NDktepCZL5wbG1zUyoJ8fLCamIokyQe+gUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596730; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=; 
	b=YGH1HKzPvMHZa6q/Hagx9P/9FtkzRq4fP7ni8e4A2Y/Z1ZpndJtOWSQN28LbGtZCYcf0i9+y/ymbQbY9LJDXAVFCG5xj3Dfqh/mxy2B+mtgEbhHruV6nMKiF5r3708LApaUw8uBB14ohXW41GUIAnXNZf0sdCaxA2wn2GfzmY4E=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=QyG6D+C4TktUX/PqoorkXQBCJWFAvQTu829czyyfnA5engz/oFNfWoRZ5BO/6rbYka7AUkYEN7nqFfmZ6i/FipejMGUIfmKq1VKzDx2Z0BAER1+U/30qu+6BzXmoWTANj7OhFpYNlgsv6B1LhZdCyvrbP4iKWfsgg4jJeV/KBSE=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596727623619.0096008324493;
	Fri, 18 Dec 2026 17:55:27 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:05 +0000
Subject: [PATCH v3 08/23] dt-bindings: nvmem: qfprom: Add Camano compatible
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-8-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document compatible string for the QFPROM on Camano platform.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 864291025564..ad71e0061a03 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,apq8064-qfprom
           - qcom,apq8084-qfprom
+          - qcom,camano-qfprom
           - qcom,glymur-qfprom
           - qcom,hawi-qfprom
           - qcom,ipq5018-qfprom

-- 
2.56.1

