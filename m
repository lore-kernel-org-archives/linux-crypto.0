Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809743;
	b=Ydlb6z+lGXj1QihupFJHPez3NMv6d8YqkxPrL7pVzJHzwy8gDwWBB9MT7u5518zTrCr3
	 Vy2P0Br9wvcOcumCHhmtg/kdshRnJBpGOaBY9StJwoXVfqednsXOp9lA5v6JZpKCjOaz0
	 twTLHXxdIHK0kV1yhDNzHYC5BoXN/Ba2u/HPwqjFnBCu9cHbvRO9xpHcd07EvT1F0c7A0
	 wmqhtixZoDa/5uFuAqNYfY31sgzOgM2O5UzFGqXvYz9GfUQhznKCFABSeqEr43MwV2p4L
	 1R8YjNOUg6OFRNaDNT9X8+MAgXZ4hzquihMT95gV5Bs1XbPy7X11t/8uNHXVHRjIFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ze1fDNL8KwPXcd+HZGuwqZAJjvdvzQUT4Tb0zI0Dk9Y=;
	b=hdZQGhHFsytayZTGkMhFViditlnQqcuI36K5ZeQJ2eokJhRkibNjyMJWcQrlInzdyb8N
	 k8AVYPkzA0P77OXbzlDKcF2cB/uaCjp/E/dYqGI2IbFN35hoQMnt/USvPu2yT/NofEd9O
	 C27CVn1UmjWf7Av44AO4LtoykY+Qr1pJiZQZ0lyfWpMZ52YWPF5r5GZyVHDncQm7n5iCv
	 5V10qsRClKawkh/lwwcmFWBnWRbSywopaVKmsFrzvvEfksvx4nGulYZMc1flsUY9/BDGm
	 bYSXR5X1EX4NUeY2oQf97l8AgqvmwDCSkC2HZAMOqa885Szf2YD50yS4TYs2DyuLcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tb0N/Cij";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3NG2ZXH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760EC606A693
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 09:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760EC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tb0N/Cij;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3NG2ZXH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Zmmi1928934
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 09:49:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ze1fDNL8KwPXcd+HZGuwqZAJjvdvzQUT4Tb0zI0Dk9Y=; b=Tb0N/CijT5Ve78Pq
	AbFrQORwroqnd79fMZy6T20KflTNtpnyQHmryXlwZEqEdEM9GBULVG3lFiMFwmhp
	Fbe4INtWZu3Td4Uw1w19GOr6K3v6bz92JVBlq1itFL+3E2IgdbI9a8YCVVcu9tBw
	qoTtQ8n2uthFF1QKmm7DENEGwzzxLZtM62JcNRZQDOOiTvvBPXXBMUWjZYz7B2E+
	d4ZUGD5meG9EJIcGzmICOhEtcXt6j3CIzLaiGmEq21akz2jZzfuMRpYO2GV1cc9r
	cpHCSbAX9W9QYmyWE77vyLqeguTfTPc9KoPThmbm9lUdos7NfGEd+P7zGw3B0lIV
	HkXY2A==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgm8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 09:49:01 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so216739e0c.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 01:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809741; x=1797414541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze1fDNL8KwPXcd+HZGuwqZAJjvdvzQUT4Tb0zI0Dk9Y=;
        b=J3NG2ZXH7PXM0BOYftWkbKE0s1nhFLAfiF4rhJ8g3loPS8rItUQC4hn8uiPwfnxHZn
         BQgJk23bzxVTcR8DI5mw5znrTLuBWQeIVpGs4ocVivIOn6n9sbWCbEyIMpWrBBPcp8Vk
         mlpIdUKbpej8EQwrr8huky8myfMTT25SisyV0X3rK+vYsf+ACf3n7AoXlx+ydrxG0qMM
         Bod6W0JjQbZox45uCALmqhvHv3PYkQpmzRTghiFlDzbpTaFA51hB46irH+f3FXKh40C0
         ditHAZ+ZtlwkNdgHKmyW81eE6WIHCaEhcPMfNY6kfiNAzVJQOFNZ4+8xT+pEwJieeyYy
         c4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809741; x=1797414541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ze1fDNL8KwPXcd+HZGuwqZAJjvdvzQUT4Tb0zI0Dk9Y=;
        b=ojXwgBvvKJIkILGVdujoWzaxuYq3TJO5c9TiI6/xdjrLH62AWo+tRPmqsPEIsEBctl
         aqD9EqiNTTQorNoXa5LGvdYdZjiPb6Skwi3tAZaDtadhlIQVCE2Xw2kk/5czohu8gGDu
         7BVX5pa7pW+aHcBtTe3AXU+FnvFkq7tEB0ATBn27JcWG7bhGJPKT6sjGgWsZQpPECnVw
         jD2WkyHV9m6AFZ7RT/ifhxCrARDhP+p9Xt2HKcXZ34h4/h9Pv/am+Ig60Nj6QfkGTF9G
         7QO6t39DPBf2/EHIsDUavuVg0WdGO5cWMMYeIeI1U+XIuOUGb/y56RIsa54fCrDu/I43
         bItw==
X-Gm-Message-State: AB4q+uGqSG24lbHO1bIALzuxVvYWrjhCUS0bxsLH7sgI/mUnrtPQxe8T
	0XWFwEAS1wVjKVVhIMrl5QQVtC+wEjkCgWAj3wTsRezyzvDmtRcY5TG+wnIsckZUD6yK5ExVDt+
	TmMuLSZLqmK3GLB3oomCxAoaYOx2viFzu9NohkoT+ULch/AfOONpjh0x5fHe9wE4cOSM=
X-Gm-Gg: AZFdTZfQxhaz7m9uIoVW1S9vGK2E3UaDdpKUjHgrs0C0QE8klFd4fzDueyWMftV2PHe
	mgWk6/kocKBRi053/luRd2xYQLnz5OnDezo+oKQrR/zlPh+K6mn+oNPEHmdLNinDyKUEUKy2+HV
	dFk9MZ7wpLLmDb30beF92ngLmRxtW4724nZFTxevuOMHiECCNPOMyBlSIOGi/vkkGHgrU2Rlouq
	RlGTvew3eXoNVT8GY2lUeL23MMXwqqBkqdYTERESJvJTRQTZ3bU3e27v5o2UXACoe+09vP07TUt
	1c9dhxAecdtI0lz61F+WHhZPlYQ7GHuNMf6VGrHpMh1syyHOAiwI3gGiZjuIFnWP5D/T6pI8XLB
	MHp30/XPhqba/+yDxjaCrChcwMAtJJLKhSX/8FL7nCjrfkygkDd3AYU/3DM0SE0sxKDB3htbhlW
	e/XCz6t49hq6TOClEedny+Be78qzwyDFOO5nBnzA1grFwPYGwisFUhV5bmROYJRCs=
X-Received: by 2002:a05:6102:6a93:b0:7db:1778:fb53 with SMTP id ada2fe7eead31-7db48fdb7ecmr677040137.32.1796809740283;
        Wed, 09 Dec 2026 01:49:00 -0800 (PST)
X-Received: by 2002:a05:6102:6a93:b0:7db:1778:fb53 with SMTP id ada2fe7eead31-7db48fdb7ecmr677025137.32.1796809739658;
        Wed, 09 Dec 2026 01:48:59 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 10:48:44 +0100
Subject: [PATCH v17 2/2] crypto: qce - split the crypto driver into core
 and crypto parts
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
Message-Id: <20261209-qce-fix-self-tests-v17-2-7845dd46b078@oss.qualcomm.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=22515;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=gCnJCuNIFEtKS5VbYOx+cBFczDZtzOALJdAbnRov388=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGSQFXKpMwkNT2mHVoRgT29D6v4PLhcYn6TrUV
 a9FY9ojnGKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxkkBQAKCRAFnS7L/zaE
 w5EhEACcBO9k4YWFv/d88yilbVHgBtcHAygYnF6KYgXOn7Yn2nsDQNwnbSh6aztuOhP8NplcK5r
 Ex7Pu7LSzowGnQFqrOcBifbjkJuD1BZGNx1xSIHx7UC5L2EcCf7FxXKqP8CYJHe7YEy6S+6vr7l
 vFtceuoscwB7XNOnWp1Xj68HGqGRG5vwlSok5Tezz971K90PnttuakPPSCqlY8S2AZcEajFUmnO
 9l+pbB5wh5hMfs4aKR7ISHDSOsdEoW8sLr8FySD0jWn8HhQak48QM2w1JcchkGLN8SPzXtMfGyS
 R+JpuAMRW/amTua9fikWwvybzPLMAlb0fAp8W1Lv6VcRhCEMOa2ErJ7Yg/XhWee0jiopfigLwd3
 tNYHWkSHfYu4wo3yxpPXIZvHWLcNhdpgS6MUq5HAFCSgno71l322k94/f19zgXQMX+kdJ5Sf4D8
 7OZKv2lz8+o9ZOZM0lvpxunI8xHVSCW4+0DYesmnZzeMkajLBj7Tu99YPZ59ygdmRJ9oqYpMryy
 jvWEt/epEmuItBT+88CyQZsBYVuvwq/aemJoW+oBEy3H88dS5nS9h4snq0T2ltv8LOhbHgx5cDp
 cKbHiloujeSsb6RoFw6XRCSjBgFt7RyM4+lZjTlaQlHsOrWpSwGsVZAJwmU9yV+QsTw3+xZVwjx
 O3YEARw2R02h1qw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: rZzihRddDmU4AfY3BfPwkOghW60Hr_jz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXyuJfK83uJBxS
 P0SDKJqIVX9G6hYPQJkln+1RR5x7+Bb8kRLw38npc7hXnQ6onrJtC3+zxmugKms/tcP8caNmL2H
 GEcGQ8r63sXHO5sJn7axlFeyl72K/3L8MOBtqWyfIDerT2NssK139RyRF2M6iuQ8RsVgaM8oPOE
 VsfB0po08t/mqScqAuOewV0Hbv4HawZCKqksO9VCBhPSEKylvg83IlxN0m6hX7cfMzhcbmxoSND
 Hygrr40dfmycta+2zniT5B/1OfkT9TiVxn4lhpLB96dYBivJBWWUP4IiaaKN/6ISmvVAEryLiXe
 K9Pn3CYAkRvGySTgaMpLIiKnkTeHwIfXIDiuHe93oFdcWblslYltqsgVZ3GZ5nO0dCq5MhEsQWE
 Hp84myyY4by6wFIDy1I66mHwF/lLYp6N0lZyq2rTmTfefiDhcYBk11iUVfx6qzaj9OGOJD2Y4OD
 qqxPixNWzpH0aoXddGA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19240d cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=AYIBIWjdcUH-C1RBrXAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: rZzihRddDmU4AfY3BfPwkOghW60Hr_jz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX3g9BhMZx2aNC
 kGooFisCSWbuoe1WQCL74la4EvU/+BQVZJ4l0LH4jEOCl3QbqFicGIUhfak1C8izX7/LiPfw0GY
 ALTT/6R3ZzHUyStYKZm0P5+BPZR5vCk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

Most users don't want to enable the crypto features of the Qualcomm
Crypto Engine driver. However, they still want it to scale down the
interconnect votes to 0 when unused. Additionally, more features for
this IP will be supported in the future (for instance: for secure media
playback use-cases) but this functionality will most likely require a
new in-kernel API.

The best course of action in this case is to split the driver into its
core part and sub-modules providing additional functionalities
registered with different kernel subsystems.

This patch does several things at once but it's necessary to do this
together in order to retain bisectability.

First: convert the existing crypto driver from its platform bus
implementation to using the auxiliary bus.

Next: add a new SOC driver that serves as the core module for controlling
the QCE IP - its purpose is to bind to the QCE devicetree node, request
an interconnect handle and enable runtime power-management so that it can
be scaled down by the kernel. Its other feature is registering the
auxiliary child devices: for now just the crypto device but the list will
be extended as we add support for more "logical" modules.

Finally: update the relevant defconfig entries: enable the QCE core
driver by default and disable the crypto module.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   9 +--
 drivers/crypto/qce/aead.c           |  12 ++--
 drivers/crypto/qce/core.c           |  98 ++++++++++++++---------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++--
 drivers/crypto/qce/skcipher.c       |  12 ++--
 drivers/soc/qcom/Kconfig            |  12 ++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         | 121 ++++++++++++++++++++++++++++++++++++
 11 files changed, 212 insertions(+), 74 deletions(-)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index c54bd79c30701ebe59c0e6ef3b43309926154bb3..2413ad6f4d4b02163ad880bd8ae0ca30b1aa7cbb 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -1135,6 +1135,7 @@ CONFIG_ASPEED_LPC_CTRL=m
 CONFIG_ASPEED_LPC_SNOOP=m
 CONFIG_ASPEED_P2A_CTRL=m
 CONFIG_QCOM_COMMAND_DB=m
+CONFIG_QCOM_CRYPTO_CORE=m
 CONFIG_ROCKCHIP_IODOMAIN=y
 CONFIG_SOC_TI=y
 CONFIG_KEYSTONE_NAVIGATOR_QMSS=y
@@ -1306,7 +1307,6 @@ CONFIG_CRYPTO_DEV_ATMEL_AES=m
 CONFIG_CRYPTO_DEV_ATMEL_TDES=m
 CONFIG_CRYPTO_DEV_ATMEL_SHA=m
 CONFIG_CRYPTO_DEV_MARVELL_CESA=m
-CONFIG_CRYPTO_DEV_QCE=m
 CONFIG_CRYPTO_DEV_ROCKCHIP=m
 CONFIG_CRYPTO_DEV_STM32_HASH=m
 CONFIG_CRYPTO_DEV_STM32_CRYP=m
diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..418ab274d35c260005e05a179f2c2ab0f408b8d4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1562,6 +1562,7 @@ CONFIG_MTK_CMDQ=m
 CONFIG_MTK_DEVAPC=m
 CONFIG_MTK_PMIC_WRAP=y
 CONFIG_MTK_SVS=m
+CONFIG_QCOM_CRYPTO_CORE=m
 CONFIG_QCOM_SPM=m
 CONFIG_ROCKCHIP_IODOMAIN=y
 CONFIG_TI_PRUSS=m
@@ -1811,7 +1812,6 @@ CONFIG_CRYPTO_AES_ARM64_CE_CCM=y
 CONFIG_CRYPTO_DEV_SUN8I_CE=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
 CONFIG_CRYPTO_DEV_FSL_DPAA2_CAAM=m
-CONFIG_CRYPTO_DEV_QCE=m
 CONFIG_CRYPTO_DEV_TEGRA=m
 CONFIG_CRYPTO_DEV_ZYNQMP_AES=m
 CONFIG_CRYPTO_DEV_ZYNQMP_SHA3=m
diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index f6b083ed284e57cea70c1c6a9d55efb29556510e..1f8c1cf473195668b4961b4d82e3889fd885787d 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -511,8 +511,10 @@ source "drivers/crypto/intel/Kconfig"
 
 config CRYPTO_DEV_QCE
 	tristate "Qualcomm crypto engine offloader"
-	depends on ARCH_QCOM || COMPILE_TEST
+	depends on QCOM_CRYPTO_CORE || COMPILE_TEST
 	depends on HAS_IOMEM
+	depends on PM
+	select AUXILIARY_BUS
 	help
 	  This driver supports Qualcomm crypto engine offloader hardware. To
 	  compile this driver as a module, choose M here. The module will be
@@ -522,9 +524,8 @@ config CRYPTO_DEV_QCE
 	  this driver does not have exclusive access to the hardware, and may
 	  cause races with the secure world. It is also *slower* than the
 	  CPU for the same algorithms. By default it will not register crypto
-	  algorithms and only scale down the interconnect bandwidth and disable
-	  the relevant clocks. Use qcrypto.do_register_algos=1 at your own
-	  risk!
+	  algorithms and only disable the relevant clocks. Use
+	  qcrypto.do_register_algos=1 at your own risk!
 
 config CRYPTO_DEV_QCE_SKCIPHER
 	bool
diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 8ce1a9f3c9d80ba46d5c074cc3ef45c69acf52ce..2065c46162c217484016021bbe3ee2f2db082e65 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -44,9 +44,9 @@ static void qce_aead_done(void *data)
 		dev_dbg(qce->dev, "aead dma termination error (%d)\n",
 			error);
 	if (diff_dst)
-		dma_unmap_sg(qce->dev, rctx->src_sg, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
 
-	dma_unmap_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	if (IS_CCM(rctx->flags)) {
 		if (req->assoclen) {
@@ -442,14 +442,14 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
 	if (ret)
 		return ret;
-	dst_nents = dma_map_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
 		goto error_free;
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dev, rctx->src_sg, rctx->src_nents, dir_src);
+		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
 		if (src_nents < 0) {
 			ret = src_nents;
 			goto error_unmap_dst;
@@ -478,9 +478,9 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
 error_unmap_dst:
-	dma_unmap_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:
 	if (IS_CCM(rctx->flags) && rctx->assoclen) {
 		sg_free_table(&rctx->src_tbl);
diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 204e330f530946988b831201c2165b8420f73ee1..e35027093baa6d5eeb3656a97f84d9553114b74a 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -3,15 +3,16 @@
  * Copyright (c) 2010-2014, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/device.h>
+#include <linux/device-id/auxiliary.h>
 #include <linux/dma-mapping.h>
-#include <linux/interconnect.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
-#include <linux/platform_device.h>
+#include <linux/of_address.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
@@ -29,8 +30,6 @@ MODULE_PARM_DESC(do_register_algos, "Enable registering the crypto algorithms.")
 
 #define QCE_QUEUE_LENGTH	1
 
-#define QCE_DEFAULT_MEM_BANDWIDTH	393600
-
 static const struct qce_algo_ops *qce_ops[] = {
 #ifdef CONFIG_CRYPTO_DEV_QCE_SKCIPHER
 	&skcipher_ops,
@@ -204,24 +203,50 @@ static int qce_check_version(struct qce_device *qce)
 	return 0;
 }
 
-static int qce_crypto_probe(struct platform_device *pdev)
+static void qce_put_parent_module(void *data)
+{
+	module_put(data);
+}
+
+static int qce_crypto_probe(struct auxiliary_device *auxdev,
+			    const struct auxiliary_device_id *id)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &auxdev->dev;
+	struct module *parent;
 	struct qce_device *qce;
+	struct resource res;
 	int ret;
 
+	/*
+	 * Registered algorithms only pin this module. Pin the parent driver's
+	 * module too, so that it can't be unloaded - taking this device and
+	 * the algorithms with it - while transforms are still in use.
+	 */
+	parent = dev->parent->driver->owner;
+	if (!try_module_get(parent))
+		return -ENODEV;
+
+	ret = devm_add_action_or_reset(dev, qce_put_parent_module, parent);
+	if (ret)
+		return ret;
+
 	qce = devm_kzalloc_obj(dev, *qce);
 	if (!qce)
 		return -ENOMEM;
 
 	qce->dev = dev;
-	platform_set_drvdata(pdev, qce);
+	qce->dma_dev = dev->parent;
+	auxiliary_set_drvdata(auxdev, qce);
 
-	qce->base = devm_platform_ioremap_resource(pdev, 0);
+	ret = of_address_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return ret;
+
+	qce->base = devm_ioremap_resource(dev, &res);
 	if (IS_ERR(qce->base))
 		return PTR_ERR(qce->base);
 
-	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	ret = dma_set_mask_and_coherent(qce->dma_dev, DMA_BIT_MASK(32));
 	if (ret < 0)
 		return ret;
 
@@ -237,20 +262,18 @@ static int qce_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(qce->bus))
 		return PTR_ERR(qce->bus);
 
-	qce->mem_path = devm_of_icc_get(dev, "memory");
-	if (IS_ERR(qce->mem_path))
-		return PTR_ERR(qce->mem_path);
-
 	/*
-	 * Enable runtime PM after clocks and ICC path are acquired so that
-	 * the resume callback can enable clocks and apply the ICC bandwidth
-	 * vote before any hardware access takes place.
+	 * Enable runtime PM after clocks are acquired so that the resume
+	 * callback can enable them before any hardware access takes place.
 	 */
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
+	pm_runtime_set_autosuspend_delay(dev, 100);
+	pm_runtime_use_autosuspend(dev);
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev, pm);
 	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
 	if (ret)
 		return ret;
@@ -279,31 +302,17 @@ static int qce_crypto_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	/* Configure autosuspend after successful init */
-	pm_runtime_set_autosuspend_delay(dev, 100);
-	pm_runtime_use_autosuspend(dev);
-	pm_runtime_mark_last_busy(dev);
-
 	return 0;
 }
 
 static int qce_runtime_suspend(struct device *dev)
 {
 	struct qce_device *qce = dev_get_drvdata(dev);
-	int ret;
 
 	clk_disable_unprepare(qce->core);
 	clk_disable_unprepare(qce->iface);
 	clk_disable_unprepare(qce->bus);
 
-	ret = icc_set_bw(qce->mem_path, 0, 0);
-	if (ret) {
-		clk_prepare_enable(qce->bus);
-		clk_prepare_enable(qce->iface);
-		clk_prepare_enable(qce->core);
-		return ret;
-	}
-
 	return 0;
 }
 
@@ -312,14 +321,9 @@ static int qce_runtime_resume(struct device *dev)
 	struct qce_device *qce = dev_get_drvdata(dev);
 	int ret;
 
-	ret = icc_set_bw(qce->mem_path, QCE_DEFAULT_MEM_BANDWIDTH,
-			 QCE_DEFAULT_MEM_BANDWIDTH);
-	if (ret)
-		return ret;
-
 	ret = clk_prepare_enable(qce->core);
 	if (ret)
-		goto err_core;
+		return ret;
 
 	ret = clk_prepare_enable(qce->iface);
 	if (ret)
@@ -335,8 +339,7 @@ static int qce_runtime_resume(struct device *dev)
 	clk_disable_unprepare(qce->iface);
 err_iface:
 	clk_disable_unprepare(qce->core);
-err_core:
-	icc_set_bw(qce->mem_path, 0, 0);
+
 	return ret;
 }
 
@@ -345,25 +348,22 @@ static const struct dev_pm_ops qce_crypto_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
 };
 
-static const struct of_device_id qce_crypto_of_match[] = {
-	{ .compatible = "qcom,crypto-v5.1", },
-	{ .compatible = "qcom,crypto-v5.4", },
-	{ .compatible = "qcom,qce", },
+static const struct auxiliary_device_id qce_crypto_ids[] = {
+	{ .name = "qce.crypto", },
 	{}
 };
-MODULE_DEVICE_TABLE(of, qce_crypto_of_match);
+MODULE_DEVICE_TABLE(auxiliary, qce_crypto_ids);
 
-static struct platform_driver qce_crypto_driver = {
+static struct auxiliary_driver qce_crypto_driver = {
 	.probe = qce_crypto_probe,
+	.id_table = qce_crypto_ids,
+	.name = "qce-crypto",
 	.driver = {
-		.name = KBUILD_MODNAME,
-		.of_match_table = qce_crypto_of_match,
 		.pm = pm_ptr(&qce_crypto_pm_ops),
 	},
 };
-module_platform_driver(qce_crypto_driver);
+module_auxiliary_driver(qce_crypto_driver);
 
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("Qualcomm crypto engine driver");
-MODULE_ALIAS("platform:" KBUILD_MODNAME);
 MODULE_AUTHOR("The Linux Foundation");
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index eb6fa7a8b64a81daf9ad5304a3ae4e5e597a70b8..6eda6e617b811420c0c3cc53988cb15a23abafe2 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -20,6 +20,9 @@
  * @result: result of current transform
  * @base: virtual IO base
  * @dev: pointer to device structure
+ * @dma_dev: pointer to the device to use for DMA mapping calls; this is the
+ *           auxiliary bus device's parent, which is the one that actually
+ *           went through DMA/IOMMU configuration
  * @core: core device clock
  * @iface: interface clock
  * @bus: bus clock
@@ -37,8 +40,8 @@ struct qce_device {
 	int result;
 	void __iomem *base;
 	struct device *dev;
+	struct device *dma_dev;
 	struct clk *core, *iface, *bus;
-	struct icc_path *mem_path;
 	struct qce_dma_data dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 4e00b2e3258ba292e965baae50c049d7672d5cd0..1f929b8d7c5a8c3dc977796b4314ede83318125a 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -48,8 +48,8 @@ static void qce_ahash_done(void *data)
 	if (error)
 		dev_dbg(qce->dev, "ahash dma termination error (%d)\n", error);
 
-	dma_unmap_sg(qce->dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
-	dma_unmap_sg(qce->dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 
 	memcpy(rctx->digest, result->auth_iv, digestsize);
 	if (req->result && rctx->last_blk)
@@ -94,14 +94,14 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		return rctx->src_nents;
 	}
 
-	src_nents = dma_map_sg(qce->dev, req->src, rctx->src_nents,
+	src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents,
 			       DMA_TO_DEVICE);
 	if (!src_nents)
 		return -EIO;
 
 	sg_init_one(&rctx->result_sg, qce->dma.result_buf, QCE_RESULT_BUF_SZ);
 
-	ret = dma_map_sg(qce->dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	ret = dma_map_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 	if (!ret) {
 		ret = -EIO;
 		goto error_unmap_src;
@@ -123,9 +123,9 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 error_terminate:
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_dst:
-	dma_unmap_sg(qce->dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 error_unmap_src:
-	dma_unmap_sg(qce->dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 79f764429edc469a4f06319b0113afefc96a5ae1..7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -48,8 +48,8 @@ static void qce_skcipher_done(void *data)
 			error);
 
 	if (diff_dst)
-		dma_unmap_sg(qce->dev, rctx->src_sg, rctx->src_nents, dir_src);
-	dma_unmap_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
 
@@ -124,14 +124,14 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	sg_mark_end(sg);
 	rctx->dst_sg = rctx->dst_tbl.sgl;
 
-	dst_nents = dma_map_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
 		goto error_free;
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dev, req->src, rctx->src_nents, dir_src);
+		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
 		if (!src_nents) {
 			ret = -EIO;
 			goto error_unmap_dst;
@@ -160,9 +160,9 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
 error_unmap_dst:
-	dma_unmap_sg(qce->dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
+	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:
 	sg_free_table(&rctx->dst_tbl);
 	return ret;
diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 535c8619197b3e889e536da072ab89d3bb729804..b1979886584ff485bf6ec41149d16a6e16fbbe64 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -121,6 +121,18 @@ config QCOM_PMIC_GLINK
 	  Say yes here to support USB-C and battery status on modern Qualcomm
 	  platforms.
 
+config QCOM_CRYPTO_CORE
+	tristate "Qualcomm Crypto Engine core driver"
+	default m if ARCH_QCOM
+	depends on PM
+	select AUXILIARY_BUS
+	help
+	  Core driver for the Qualcomm Crypto Engine. Say yes here to enable
+	  the top-level driver that binds to the devicetree node representing
+	  the QCE, registers the sub-devices implementing actual QCE
+	  functionalities and sets up runtime PM allowing the interconnects to
+	  scale down.
+
 config QCOM_RAMP_CTRL
 	tristate "Qualcomm Ramp Controller driver"
 	help
diff --git a/drivers/soc/qcom/Makefile b/drivers/soc/qcom/Makefile
index bddd6f0a583673047067b1f0be725b8bb5d860de..9ef0f11d015852d1f599769074d761f1140c08e9 100644
--- a/drivers/soc/qcom/Makefile
+++ b/drivers/soc/qcom/Makefile
@@ -15,6 +15,7 @@ obj-$(CONFIG_QCOM_PMIC_GLINK)	+= pmic_glink_altmode.o
 obj-$(CONFIG_QCOM_PMIC_PDCHARGER_ULOG)	+= pmic_pdcharger_ulog.o
 CFLAGS_pmic_pdcharger_ulog.o	:=  -I$(src)
 obj-$(CONFIG_QCOM_QMI_TMD) += qmi_tmd.o
+obj-$(CONFIG_QCOM_CRYPTO_CORE)	+= qce-core.o
 obj-$(CONFIG_QCOM_QMI_HELPERS)	+= qmi_helpers.o
 qmi_helpers-y	+= qmi_encdec.o qmi_interface.o
 obj-$(CONFIG_QCOM_RAMP_CTRL)	+= ramp_controller.o
diff --git a/drivers/soc/qcom/qce-core.c b/drivers/soc/qcom/qce-core.c
new file mode 100644
index 0000000000000000000000000000000000000000..4a28e02f3b371b7effb1d36e37b2474b406dbb40
--- /dev/null
+++ b/drivers/soc/qcom/qce-core.c
@@ -0,0 +1,121 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 Qualcomm Technologies, Inc. and/or its subsidiaries
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/device.h>
+#include <linux/device-id/of.h>
+#include <linux/err.h>
+#include <linux/interconnect.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+
+#define QCE_DEFAULT_MEM_BANDWIDTH 393600
+
+static const char *const qce_core_aux_devs[] = { "crypto" };
+
+#define QCE_CORE_NUM_SUBDEVS ARRAY_SIZE(qce_core_aux_devs)
+
+struct qce_core_data {
+	struct icc_path *mem_path;
+	struct auxiliary_device *subdevs[QCE_CORE_NUM_SUBDEVS];
+};
+
+static void qce_core_destroy_subdevs(struct qce_core_data *data)
+{
+	for (int i = QCE_CORE_NUM_SUBDEVS - 1; i >= 0; i--) {
+		if (data->subdevs[i])
+			auxiliary_device_destroy(data->subdevs[i]);
+	}
+}
+
+static int qce_core_probe(struct platform_device *pdev)
+{
+	struct auxiliary_device *auxdev;
+	struct device *dev = &pdev->dev;
+	struct qce_core_data *data;
+	int ret;
+
+	data = devm_kzalloc_obj(dev, *data);
+	if (!data)
+		return -ENOMEM;
+
+	data->mem_path = devm_of_icc_get(dev, "memory");
+	if (IS_ERR(data->mem_path))
+		return PTR_ERR(data->mem_path);
+
+	platform_set_drvdata(pdev, data);
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	PM_RUNTIME_ACQUIRE(dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	for (int i = 0; i < QCE_CORE_NUM_SUBDEVS; i++) {
+		auxdev = auxiliary_device_create(dev, "qce", qce_core_aux_devs[i], NULL, 0);
+		if (!auxdev) {
+			qce_core_destroy_subdevs(data);
+			return -ENOMEM;
+		}
+
+		data->subdevs[i] = auxdev;
+	}
+
+	return 0;
+}
+
+static void qce_core_remove(struct platform_device *pdev)
+{
+	struct qce_core_data *data = platform_get_drvdata(pdev);
+
+	qce_core_destroy_subdevs(data);
+}
+
+static int qce_core_runtime_suspend(struct device *dev)
+{
+	struct qce_core_data *data = dev_get_drvdata(dev);
+
+	return icc_set_bw(data->mem_path, 0, 0);
+}
+
+static int qce_core_runtime_resume(struct device *dev)
+{
+	struct qce_core_data *data = dev_get_drvdata(dev);
+
+	return icc_set_bw(data->mem_path, QCE_DEFAULT_MEM_BANDWIDTH,
+			  QCE_DEFAULT_MEM_BANDWIDTH);
+}
+
+static const struct dev_pm_ops qce_core_pm_ops = {
+	RUNTIME_PM_OPS(qce_core_runtime_suspend, qce_core_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
+static const struct of_device_id qce_core_of_match[] = {
+	{ .compatible = "qcom,crypto-v5.1" },
+	{ .compatible = "qcom,crypto-v5.4" },
+	{ .compatible = "qcom,qce" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qce_core_of_match);
+
+static struct platform_driver qce_core_driver = {
+	.probe = qce_core_probe,
+	.remove = qce_core_remove,
+	.driver = {
+		.name = KBUILD_MODNAME,
+		.of_match_table = qce_core_of_match,
+		.pm = pm_ptr(&qce_core_pm_ops),
+	},
+};
+module_platform_driver(qce_core_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Qualcomm crypto engine core driver");
+MODULE_AUTHOR("Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>");

-- 
2.47.3

