Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828931;
	b=atTAHNTuFSxjMj5ny3PxTz1mCCE0MxmznsvQtnffGvBoxFynDpSTphqSCNK6DBwIXUrc
	 nlYTyZmfNIurKjbH5jspYTV+QHHrTSqcRjdxf00x/BW/lB2H3IZLv2fC9sUwZyOK8fjTu
	 X2INUyFE4ndSwsGrdDNBik3bHrTT7oieD5iI7EaxigneoAACzoj5do6Y8kI5tfpI7Ux55
	 HXX2Gt5dEw0WlzhQftm/b1WwBvB5K/W/dD0PMOGX1z3S0i/5LTKY67uS1CEzcF7RXprzf
	 3o1sRAIiwIUt0I8jDRboZYORVn9ecaZZTJYaQDgVXE8YTNbXZWhpLpQUG4OocGn7w4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4YOV403HORJXwS543SgMilAOcCMsGdCSP0oTQFPgSC0=;
	b=SbUXkiRDWjh6m2U/UpwKuE0pyCIlKeqr2xZNz6446r+5G2D+9jJbX08vKpLERqtADZfa
	 Q5O1X1qgeLWhiMXx0nRsf8uP0L9zivBe/oRW7wCrLiKEYgIJEP00/CenD68518NgY2d9l
	 sBSmK+j+BARjCDzb+7A1MRE3awNVHcFXmshbqvLiiAJCv33Um2okJa5A8I/Pz+dwU0Dii
	 Q/4a3vy7C3pn4YM0+Zn+gMNhpARCxo35s5ErZC8tBr6yk+N5HyZhEtLuuMpUG1NnbnKYd
	 peQ2MMDayPUen00LPTd9ZKmUXF+HRUlEnBnGDzqBH4YjOap6CuBNK3htih64FiE5Muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dPlqfCrV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eu1sMWBI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE24606A330
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE24606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dPlqfCrV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eu1sMWBI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmXM3088616
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4YOV403HORJXwS543SgMil
	AOcCMsGdCSP0oTQFPgSC0=; b=dPlqfCrVh1eS3Z33oh5lCqhJ+ziX7fbHYGynNc
	7XarJkfOcVTDO2rcZX5GiiLqjGrDJfIkz8Ymy+MlSE2F2WrcoUp1EiHu7c7b0Aac
	EeWl5oRk8P0jo/F/M4214c94MenNOc1tZQ0pQZB1HYfX6CLmOCX0F56iNhWNHCfE
	uL8ZGUqqk9S5lR7u3QnI7kUEuxfvrxL3pmnFFMU+pcVrJRHD9SIX9f5Qk9EsgOi1
	HZpDGlkcvKDcjtdKHQN1nhnHvqzpd4CGmM2FZeYiJ9wA/KDGSqIUXg3oab+dfkES
	9+oslrjcm5lmlXd/CvFkNacspfKc2xJVvBnfGAGKFfWbHBuA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6hr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:08:49 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bdee091feso1272959d50.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828929; x=1797433729; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4YOV403HORJXwS543SgMilAOcCMsGdCSP0oTQFPgSC0=;
        b=eu1sMWBIqxHpwh78Rn80RftUZqXPF/qqRfRdZmcLZPrLHJftjBuNE1D33jlK+fbUPG
         AU0xFVfVDz4AY2N7aCRa/IgmeNRUdaHR1UiioUAoCvoFhs0j6n/kGp7EVb978h0St+Zm
         h0/taeRDcFs9gYLfUBXhXKfnLYGPjI8osMmhbByUZ2eHPsEwvGxAhj4SGk7E5ahR/8M2
         83mu8vK419dsdDt/OjxRyIbV3vi4WivuyBiXRLUluhHCddV/pj7WCv6zkGRVNKLrWq1Q
         ADaly2p/i+wydDkwXqN8q7QXQWA6oJ/axSxZZMB/p0g/jKbgT+Mw4GsEkVO4O3iMiAgf
         KW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828929; x=1797433729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4YOV403HORJXwS543SgMilAOcCMsGdCSP0oTQFPgSC0=;
        b=XgOL7xUZt9kSCLEIp0GDG45ObSAoLRF3SKhJVaiB2fy3hqrCxtJ45vmL0/0qw44Mrq
         UdtW4kXtSuRm0BrGcSVYgvwcnzekuSiBAhoInohhHJif+WDM6G89aj3KjKZaxxipj1AN
         hJqppVPt6pzh6VrhmVDPloLszONq2wtdIpDboVUiupBaPKpF3lCBlOWMWbedKip4D7ep
         Ra8RKobrX5uAH/x95yo8FcQtNuvNMc3wBYq01HBaCsya3+3V6O0k6J/1rD7Ix5wpHzCS
         Dce2yNProZximzIsuXUlBER0lhtMVUHA9bmHW9CanLHbawL0SKDfCV2zWz+Afqqz+0/3
         x3pA==
X-Forwarded-Encrypted: i=1; AL+hErEjILNxC2GZLT8X80Vi9NV69plTbvtA12zecoqAUSZPe5RXRwmene57VhnyMreTqiu+yIq90pkwAWUZVqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e05c0pcDBjldP/0KJKf5sYScD+bhrJm01x7TFiOlOPHltJZQ6
	FIL+b/+YoDSEkoMl8GPiTphJGKIPoUHMqgoNy3n+q6oFqcavZyLtNDHW3uoJEDs1jGkDAZtR6Qo
	rufM+jjjUMqGc+kVouqtHkmCCWI5/GlewhJ+QntsrtJ8Q6OUjVl5upSsqkd3qMEvsN10=
X-Gm-Gg: AZFdTZc3N75GLPobibRXSQS5FxuzQFhQxkQpR5u7X72evCuvAIJ0YAj6vVjz966BGbu
	Um2o3LWvWwGmbv/iOgpVnysvi1bn0eB9/DXpoKJXSxHhvUqZtAVaNNPWToXxJnD9fiBDti4rdiR
	ey7JWYTdgAD8RnPbs5NTZmGDHKpWRsnOEt11MldNphBSMkHViEQ8DeC+8MhpSwas+T9USYxi7/e
	/Ifcwpc0PHVY+xBCRBajqOpFRMine+LZY9AOmGVOVdIbYB1jrwjh/MHP0ikAv4V0MIFtpPKnp7g
	JiBhtJ4ASDdOcPe5YCqViVOjBjZVxrnXX+6Vy9DBoOBWvpR8N3xVSgbkz3cE/dGnXib0qOdmlLs
	oyaiL8EZ7rH/4BgfT20F5tH5dq06s3wRgxVTe9bV6/nOep+IhyDOlN4zre73OIloM+AieOcq0zH
	yWFj2LiivsTcw46NYQDsrr/LoKKMYhW0nwXpCWJ9YIWc+0IJevd0rHorOwzqUjqwE=
X-Received: by 2002:a05:690e:c89:b0:67d:b8e9:c3a with SMTP id 956f58d0204a3-6802da8c0acmr968797d50.55.1796828928672;
        Wed, 09 Dec 2026 07:08:48 -0800 (PST)
X-Received: by 2002:a05:690e:c89:b0:67d:b8e9:c3a with SMTP id 956f58d0204a3-6802da8c0acmr968765d50.55.1796828927979;
        Wed, 09 Dec 2026 07:08:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v25 00/11] crypto/dmaengine: qce: introduce BAM locking and
 use DMA for register I/O
Date: Wed, 09 Dec 2026 16:08:32 +0100
Message-Id: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPBuGWsC/3XUyW7bMBAG4FcxdK4EcrgbRZH3KHrg6giVrFpUj
 BRB3r1Dx4GFhjxYgBZ/HJI/563LcR1j7o6Ht26N1zGPyxlvQHw7dP7Znk+xHwM+6ICAoJSw/uK
 XGS+x93PoQ8x+7b2IxlGaoiSmwz/+WWMaX2/qz194/zzmbVn/3ga56vL0k5M17qp70kcfgrfA8
 CefpvFs12VY1lNXvKvZGaCrhkHDWJEUOG0UwBeDkgcC1FQRSlBJSUXukgo28Kcl5+HyYif8eB7
 wcrfopyUJI1C3KFro0CSC45pAy4KdhQVULUCLGZ2YSiBjIi2L7S1VtxhaxEgdHU/a86bFdxawu
 sXLeuFbmzjujGqul3hYvLVeouygdoJJijsQVMuSOwsac5TF4iIF6m1yzrcs9bBEKxMKLcGsMIJ
 T7pRpWXpnQWOOJenG4LEyIJ1NzbrM3qofGloSTzRXkIJ3iduGBeRhSajPEUruhUwSQ6+5J6Jl7
 XKvaD0TUHLvPAjNIsXymhbsrfo+AtzOIwlUO1DAZcva5V5hAVWr5J66SCDElIJt7SPwvdWYY8k
 9nh7lHA/GMF2x3j8a4xovL9hlt4/u2DmbUcKPxu14OMfXrS8DUSC6NNI55mxvLfh4+H5/YW6DY
 3/tc5xSj9CW76lUmosQuHREfa3gx/+gX65xHagyUnFqhBhO4zbYaYrnYfo9T0+n2Y7Tvfb3fz+
 QDvYpBgAA
X-Change-ID: 20251103-qcom-qce-cmd-descr-c5e9b11fe609
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=17698;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=s/9RY7QfAVcQTPXg3+C8jE/iZKAHbJaGvKbz6SJQIFs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW789RGaR2GiVCnwDdbL/bMF4TI44n3ya4u1Y
 MSdabrTn+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w4GnEACzATfz8sNiLXR9m7qWs1An9C7DF9mQZSX7LvniT+Kp3m4P2N0G4bp4qiN1M7TpxbfwEiK
 lnXG8xqFuZfKyyIJ1b76a16b8PuXmP9G2fogaTb9oj6mM1hcgs4mn+LT6wrpS0GBGhZURSCCAGp
 d+2P7fnCFPbSiEfE99SoozdqKzlSsH2vDsF4WIZ9NImr/2sM/76fso6Zq+mR2fhsuNCfpdQDgwk
 hLN9sknY8GUNPmDoMG1SrcrFC0DOHdyUhh4JAMt8Zy1FnF9e+gyCJeZmAc/OWPt7oux7zyTLog4
 z41dLTcX3KH/gakzclg5MKf/bri1fjUn7ej9PPfs7tsJdYX9NyA2p66ghNw6hq60ybuvkwBc7Qw
 EAUoDE+gf+F3pigZ3Mg+t5MfMcThpoTtAvwz1qentpX5Q5qj+PlEgsO1iQyDrxjs1FkWcoPYqP1
 p4P+u0YazD8p2WNuinESZ5JxnBP6bLqZyPA9C0xDYbJdrtNZdw9TSi0vR8TmvwYthbik1d6tiGf
 hVbopgZZ56JjCsz3mVFQFH8hZzWQfcsiUQkHNQVMCSrVYorltdRDZioNukoNQzhmAzU9KqGNdRw
 yl8H382i5Yfa6KPHoPJCLKHjbnTz3PUY7zPuv9twAnq4Gg5asWe5eC8A4Ly4xzNcBdCulIo1C53
 VDSsvLVeOlZsthQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: tOPnjvYSNHOzxMpIHXr6NJgEg2aN8tnY
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f01 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=COk6AnOGAAAA:8
 a=pGLkceISAAAA:8 a=WehS3yq4vzkVO9y6ueEA:9 a=1iArEt-fLOy9iQpf:21
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=cvBusfyB2V15izCimMoJ:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyxJjg5ioQeS5
 alUB2NBZLfKwIyNflxSDj4EtRpE1hg3YkN6iCd3ENHTkOU41yQLI58IGVb6lxT8HGhatwN568fl
 w4Ktu/Gf0qkMR80KiaHU/qbVhwwpv8I=
X-Proofpoint-ORIG-GUID: tOPnjvYSNHOzxMpIHXr6NJgEg2aN8tnY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8MPUBZCplNVq
 J551ABi6BoDLHHtRF/5ZMn2B4Cx5dS3AYTjbCpOvdwmwMulkVStkn8K5UQcbavgdKFk5HB3wVfy
 z2a9g/M/Cd1DOAQMt4rG+i3JjxUW7p2hhmcxp1DIXyzDvYbN70kOPTce9tJhUdCCSADucAJ5PdV
 RdI+l8/7u6FejrBfalyu837Cc5Pivvj6hVcP1qJ0b77lLThDXoJTxYWZyNk1KLHe5NPcDMk1ArY
 l0AV8VD/i0A3yHfeTbeP2nH2xOuS23qljAMPyvSFWWCtzxEPIDX5F5jlxxZ5j7VfXs/eUU4efNT
 45e1bvj2tQiDzvyAwB8DsDac8jy6ZeTWEMlj4ZjjveEDel1oBedVhg9scZJVsj4xx7g4C1qzur7
 TDuwuqvXtvi2IUJ4TPRIpGl/Bmd5qIxcIqEryTnaaHa0QeZDKczAncEkvTWdnN5X3+VZEjiI+wo
 w07H6oaoo2TBmF1tiIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

With QCE self-tests fixed and the driver now split into the core and
crypto parts, let's revisit the BAM locking.

This series depends on two others that are still on the list (as per the
b4 tracking) so I'm mostly sending it to solicit sashiko reviews as it's
been a while. I've addressed all the issues pointed out previously.

Merging strategy: there are build-time dependencies between the crypto
and DMA patches so the best approach is for Vinod to create an immutable
branch with the DMA part pulled in by the crypto tree.

As per our in-person discussion with Vinod at Linux Plumbers: we agreed
to keep the peripheral config as the way of communicating the scratchpad
address from the crypto engine to the DMA driver.

==

Currently the QCE crypto driver accesses the crypto engine registers
directly via CPU. Trust Zone may perform crypto operations simultaneously
resulting in a race condition. To remedy that, let's introduce support
for BAM locking/unlocking to the driver. The BAM driver will now wrap
any existing issued descriptor chains with additional descriptors
performing the locking when the client starts the transaction
(dmaengine_issue_pending()). The client wanting to profit from locking
needs to switch to performing register I/O over DMA and communicate the
address to which to perform the dummy writes via a call to
dmaengine_desc_attach_metadata().

In the specific case of the BAM DMA this translates to sending command
descriptors performing dummy writes with the relevant flags set. The BAM
will then lock all other pipes not related to the current pipe group, and
keep handling the current pipe only until it sees the the unlock bit.

In order for the locking to work correctly, we also need to switch to
using DMA for all register I/O.

On top of this, the series contains some additional tweaks and
refactoring.

The goal of this is not to improve the performance but to prepare the
driver for supporting decryption into secure buffers in the future.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v25:
- Rebase on current linux-next
- Drop commits that are wither already upstream or will not be accepted
- Don't reschedule the BAM DMA tasklet when deferring the lock
- Only clear the lock state on pipe reset
- Drop redundant checks before bam_start_dma()
- Drop an unrelated change from process_channel_irqs() from the series
- Drop the patch mapping crypto register range for DMA
- Fix the byte order of register values written over DMA
- Fix the teardown order of the done work
- Link to v24: https://patch.msgid.link/20260723-qcom-qce-cmd-descr-v24-0-4f87bb4d9938@oss.qualcomm.com

Changes in v24:
- Take the approach suggested by Stephan Gerhold where we don't
  pre-allocate lock/unlock descriptors but write them directly into the
  FIFO as needed
- Verify the peripheral config before setting the bchan->reconfigure
  flag
- Reset scratchpad address if no peripheral config was passed to
  dmaengine_slave_config()
- Verify the size of the peripheral address struct
- Remove unused local variable
- Link to v23: https://patch.msgid.link/20260721-qcom-qce-cmd-descr-v23-0-1be02deffda9@oss.qualcomm.com

Changes in v23:
- Use the same struct device that was used for mapping the scatter list
  to unmap it
- Change the type of lock_scratchpad_addr to u32 as it's a IP-local
  register offset, not a physical address
- Queue the work to retry the transfer if setting up pipe lock fails
- Fix missing argument in dev_err()
- Fix commit message wording for DMA direction
- Validate DMA direction in bam_slave_config() instead of storing it and
  rechecking later
- Link to v22: https://patch.msgid.link/20260717-qcom-qce-cmd-descr-v22-0-ff0d18b27246@oss.qualcomm.com

Changes in v22:
- Switch back to passing the QCE scratchpad register address to the BAM
  DMA driver using the slave config structure but this time provide a
  dedicated peripheral config structure
- Rename the scratchpad_addr field to lock_scratchpad_addr
- Remove leftover local variables
- Use the BAM struct device for DMA mapping instead of the QCE device
- Use cpu_to_le32() where needed
- Don't silently queue data if setting up the locks failed, defer
  transfer and emit an error message
- Remove redundant is_lock_desc check in bam_start_dma()
- Link to v21: https://patch.msgid.link/20260713-qcom-qce-cmd-descr-v21-0-bc2583e18475@oss.qualcomm.com

Changes in v21:
- Fix a potential race with new descriptors submitted while hardware is
  processing a locked sequence by clearing the bam_locked state right
  after queueing the UNLOCK descriptor
- Link to v20: https://patch.msgid.link/20260629-qcom-qce-cmd-descr-v20-0-56f67da84c05@oss.qualcomm.com

Changes in v20:
- Don't use DMA cookies for LOCK/UNLOCK descriptors as this leads to
  dmaengine state corruption
- Handle re-scheduling of a DMA transaction on full FIFO
- Fix DMA descriptor leak in qce_submit_cmd_desc()
- Link to v19: https://patch.msgid.link/20260526-qcom-qce-cmd-descr-v19-0-08472fdcbf4a@oss.qualcomm.com

Changes in v19:
- Fix more potential issues in remove path (sashiko)
- Remove unneeded return value check for vchan_tx_prep() as it can never
  fail
- Link to v18: https://patch.msgid.link/20260522-qcom-qce-cmd-descr-v18-0-99103926bafc@oss.qualcomm.com

Changes in v18:
- Free the BAM interrupt before disabling the clock in remove() path too
- convert the size assigned to command descriptors to little endian
- don't pass DMA mapping attributes to dma_map_sg() in bam_dma when
  setting up command descriptors
- Cancel the QCE workqueue *after* any outstanding DMA transfer
  completes
- When mapping the scatterlist for command descriptors: use the actual
  number of mapped segments for dmaengine_prep_slave_sg()
- Drop the leftover read_buf field from struct qce_device
- Unmap command descriptors only after terminating the RX transfer
- Pass the actual size of the metadata struct to
  dmaengine_desc_attach_metadata(), this is not really required for our
  use-case but let's do this for correctness and make sashiko happy
- Drop double assignment of bam_ce_idx in qce_clear_bam_transaction()
- Remove unused QCE_MAX_REG_READ
- Link to v17: https://patch.msgid.link/20260519-qcom-qce-cmd-descr-v17-0-53a595414b79@oss.qualcomm.com

Changes in v17:
- New patch: free the interrupt before disabling the clock in error path
  in probe()
- New patch: cancel the QCE work on device detach
- Hold the channel lock when attaching the metadata
- Reorder the operations in devm_qce_dma_request() to avoid freeing
  memory that may still be used by the DMA channel
- Register algorithms as the last step in QCE's probe() to avoid making
  the resources available to the system before the DMA is fully set up
- Fix error paths in algo request handlers
- Don't pass dmaengine attributes to map_sg_attrs() as it expects
  dma-mapping attribute flags
- Fix a dma mapping leak for command descriptors
- Rebase on top of v7.1-rc4
- Link to v16: https://patch.msgid.link/20260427-qcom-qce-cmd-descr-v16-0-945fd1cafbbc@oss.qualcomm.com

Changes in v16:
- Fix a reported race between dma_map_sg() called with spinlock taken
  and the corresponding dma_unmap_sg() called without it by moving the
  descriptor locking data into the descriptor struct
- Also queue the TX data descriptors before the command descriptors to
  match what downstream is doing
- Tweak commit messages
- Rebase on top of v7.1-rc1
- Link to v15: https://patch.msgid.link/20260402-qcom-qce-cmd-descr-v15-0-98b5361f7ed7@oss.qualcomm.com

Changes in v15:
- Extend the descriptor metadata struct to also carry the channel's
  transfer direction and stop using dmaengine_slave_config() for that
- Link to v14: https://patch.msgid.link/20260323-qcom-qce-cmd-descr-v14-0-f323af411274@oss.qualcomm.com

Changes in v14:
- Don't return an error to a client which wants to use locking on BAM
  that doesn't support it
- Add a comment describing the DMA descriptor metadata structure
- Fix memory leaks
- Remove leftovers from previous iterations
- Propagate errors from dma_cookie_assign() when setting up lock
  descriptors
- Link to v13: https://patch.msgid.link/20260317-qcom-qce-cmd-descr-v13-0-0968eb4f8c40@oss.qualcomm.com

Changes in v13:
- As part of the DMA changes in the QCE driver: reverse the order of
  queueing the descriptors in the QCE driver: queue command descriptors
  with all the register writes first, followed by all the data descriptors,
  this is in line with the recommandations from the BAM HPG
- Set the NWD (notify-when-done) bit (DMA_PREP_FENCE in dmaengine
  parlance) on the data descriptors to ensure that the UNLOCK descriptor
  will not be processed until after they have been processed by the
  engine. While technically the NWD bit is only needed on the final data
  descriptor, it's hard to tell which one *will* be the last from the
  driver's point-of-view and both the downstream driver as well as
  the Qualcomm TZ against which we want to synchronize sets NWD on every
  data descriptor,
- Revert to creating the LOCK/UNLOCK command descriptor pair in one
  place now that the NWD bit is in place,
- Link to v12: https://patch.msgid.link/20260310-qcom-qce-cmd-descr-v12-0-398f37f26ef0@oss.qualcomm.com

Changes in v12:
- Wait until the transaction is done before queueing the UNLOCK command
  descriptor
- Use descriptor metadata for communicating the scratchpad address to
  the BAM driver
- To that end: reverse the order of the series (first BAM, then QCE) to
  maintain bisectability
- Unmap buffers used for dummy writes after the transaction
- Link to v11: https://patch.msgid.link/20260302-qcom-qce-cmd-descr-v11-0-4bf1f5db4802@oss.qualcomm.com

Changes in v11:
- Use new approach, not requiring the client to be involved in locking.
- Add a patch constifying dma_descriptor_metadata_ops
- Rebase on top of v7.0-rc1
- Link to v10: https://lore.kernel.org/r/20251219-qcom-qce-cmd-descr-v10-0-ff7e4bf7dad4@oss.qualcomm.com

Changes in v10:
- Move DESC_FLAG_(UN)LOCK BIT definitions from patch 2 to 3
- Add a patch constifying the dma engine metadata as the first in the
  series
- Use the VERSION register for dummy lock/unlock writes
- Link to v9: https://lore.kernel.org/r/20251128-qcom-qce-cmd-descr-v9-0-9a5f72b89722@linaro.org

Changes in v9:
- Drop the global, generic LOCK/UNLOCK flags and instead use DMA
  descriptor metadata ops to pass BAM-specific information from the QCE
  to the DMA engine
- Link to v8: https://lore.kernel.org/r/20251106-qcom-qce-cmd-descr-v8-0-ecddca23ca26@linaro.org

Changes in v8:
- Rework the command descriptor logic and drop a lot of unneeded code
- Use the physical address for BAM command descriptor access, not the
  mapped DMA address
- Fix the problems with iommu faults on newer platforms
- Generalize the LOCK/UNLOCK flags in dmaengine and reword the docs and
  commit messages
- Make the BAM locking logic stricter in the DMA engine driver
- Add some additional minor QCE driver refactoring changes to the series
- Lots of small reworks and tweaks to rebase on current mainline and fix
  previous issues
- Link to v7: https://lore.kernel.org/all/20250311-qce-cmd-descr-v7-0-db613f5d9c9f@linaro.org/

Changes in v7:
- remove unused code: writing to multiple registers was not used in v6,
  neither were the functions for reading registers over BAM DMA-
- remove
- don't read the SW_VERSION register needlessly in the BAM driver,
  instead: encode the information on whether the IP supports BAM locking
  in device match data
- shrink code where possible with logic modifications (for instance:
  change the implementation of qce_write() instead of replacing it
  everywhere with a new symbol)
- remove duplicated error messages
- rework commit messages
- a lot of shuffling code around for easier review and a more
  streamlined series
- Link to v6: https://lore.kernel.org/all/20250115103004.3350561-1-quic_mdalam@quicinc.com/

Changes in v6:
- change "BAM" to "DMA"
- Ensured this series is compilable with the current Linux-next tip of
  the tree (TOT).

Changes in v5:
- Added DMA_PREP_LOCK and DMA_PREP_UNLOCK flag support in separate patch
- Removed DMA_PREP_LOCK & DMA_PREP_UNLOCK flag
- Added FIELD_GET and GENMASK macro to extract major and minor version

Changes in v4:
- Added feature description and test hardware
  with test command
- Fixed patch version numbering
- Dropped dt-binding patch
- Dropped device tree changes
- Added BAM_SW_VERSION register read
- Handled the error path for the api dma_map_resource()
  in probe
- updated the commit messages for batter redability
- Squash the change where qce_bam_acquire_lock() and
  qce_bam_release_lock() api got introduce to the change where
  the lock/unlock flag get introced
- changed cover letter subject heading to
  "dmaengine: qcom: bam_dma: add cmd descriptor support"
- Added the very initial post for BAM lock/unlock patch link
  as v1 to track this feature

Changes in v3:
- https://lore.kernel.org/lkml/183d4f5e-e00a-8ef6-a589-f5704bc83d4a@quicinc.com/
- Addressed all the comments from v2
- Added the dt-binding
- Fix alignment issue
- Removed type casting from qce_write_reg_dma()
  and qce_read_reg_dma()
- Removed qce_bam_txn = dma->qce_bam_txn; line from
  qce_alloc_bam_txn() api and directly returning
  dma->qce_bam_txn

Changes in v2:
- https://lore.kernel.org/lkml/20231214114239.2635325-1-quic_mdalam@quicinc.com/
- Initial set of patches for cmd descriptor support
- Add client driver to use BAM lock/unlock feature
- Added register read/write via BAM in QCE Crypto driver
  to use BAM lock/unlock feature

---
Bartosz Golaszewski (11):
      dmaengine: qcom: bam_dma: Extend the driver's device match data
      dmaengine: qcom: bam_dma: Add pipe_lock_supported flag support
      dmaengine: qcom: bam_dma: add support for BAM locking
      crypto: qce - Cancel work on device detach
      crypto: qce - Include algapi.h in the core.h header
      crypto: qce - Remove unused ignore_buf
      crypto: qce - Simplify arguments of devm_qce_dma_request()
      crypto: qce - Use existing devres APIs in devm_qce_dma_request()
      crypto: qce - Store the physical address of the crypto registers
      crypto: qce - Add BAM DMA support for crypto register I/O
      crypto: qce - Communicate the base physical address to the dmaengine

 drivers/crypto/qce/aead.c        |  10 +--
 drivers/crypto/qce/common.c      |  20 ++---
 drivers/crypto/qce/core.c        |  28 ++++++-
 drivers/crypto/qce/core.h        |   3 +
 drivers/crypto/qce/dma.c         | 171 ++++++++++++++++++++++++++++++-------
 drivers/crypto/qce/dma.h         |  11 ++-
 drivers/crypto/qce/sha.c         |  10 +--
 drivers/crypto/qce/skcipher.c    |  10 +--
 drivers/dma/qcom/bam_dma.c       | 177 ++++++++++++++++++++++++++++++++++-----
 include/linux/dma/qcom_bam_dma.h |  13 +++
 10 files changed, 369 insertions(+), 84 deletions(-)
---
base-commit: acdfbd9e79e3d328c13ef9268bd9d4713c778cf1
change-id: 20251103-qcom-qce-cmd-descr-c5e9b11fe609
prerequisite-message-id: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: e41219ac718abc654eef12f3a2381405a6563d5f
prerequisite-message-id: cover.1796741955.git.allen.lkml@gmail.com
prerequisite-patch-id: 9a1da262c575cb1a70e1c6070cd3c9aed73ad055
prerequisite-patch-id: 0c7df7d929e792349c09682f1b06dc6ac8d856e6
prerequisite-patch-id: ebdb2f47ec9c059582e7ef13936b8c1e9b94104d
prerequisite-patch-id: 01aba933a1aaeca2df215827c066563cf47c86dc
prerequisite-patch-id: 67c7cfd74510ed84292dbf58efba6e04b90b1752
prerequisite-patch-id: 46cb042c5243d5499d4f677df50480388f0ebfd9
prerequisite-patch-id: a429ff6d57464345c0a532ddc935822ac67379a2
prerequisite-patch-id: 417ea83c9c86df65d6ed541ff09770555eb97654
prerequisite-patch-id: 3142ee07c8bb6656217738e3c0d7cfccb7016c8c
prerequisite-patch-id: d681d2105a088b448c48c8a9c566c5da1665213a
prerequisite-patch-id: b8d4140737935c59d28ba79e855341f273dab5d8
prerequisite-patch-id: 9a3097760b754a827d6e232f7e5ea2b1ec99ccb3
prerequisite-patch-id: dcd30a2a2a7df4c599bbb964347b1f413b5af1cc
prerequisite-patch-id: 5244b31b4894c7da73d3ae94c01df5ad3e28e176
prerequisite-patch-id: d38b57d75326189ed93db73cf9dcd36a931d3ba3
prerequisite-patch-id: 9519c32965d3d5949dbbef967738090016b7188a
prerequisite-patch-id: 582dc748b1925f05d000ce626f1a488c13044e7f
prerequisite-patch-id: f7e465c4fc77ff5988dafe71885aa40cb28163ab
prerequisite-patch-id: ce24c671e2b4af68261c391a712d71e1986fad39
prerequisite-patch-id: 86a652550a69d4210b8fa070ff63c231b9df04c1
prerequisite-patch-id: 17a1a3ebced1a6f734cafbc8069d004b650f8774
prerequisite-patch-id: c08c8d7e861488f47a1bca4aebf8b93573f11b08
prerequisite-patch-id: 785ed7770ebd4e24da5334a9e4ed31be7a5b8b06
prerequisite-patch-id: 896732ff79d88c6cc3d59010455457f28824b1a7
prerequisite-patch-id: f98bb6c7125bb0ff1ff7040fa99f7b1cf343cdd6
prerequisite-patch-id: 97321798e2f8600f9b60e7751ba0ee6a87c18a5e
prerequisite-patch-id: ae0ba487983b4bea887b4d5c7a9f04f410d0effc
prerequisite-patch-id: ed9340d9d42b1e5064da713bf8542afccf2e2220
prerequisite-patch-id: 73f9f1ce6095635e9fe0b634b8ea7708289479e1
prerequisite-patch-id: e51649771992be553609f9bb320aad9d53e2ead3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

