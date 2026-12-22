Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921488;
	b=T+ZPYeSweqIjSSHKINQIM8QI8B1KDnHtSEKQH2fuLOOfprXEOUfYomY/M4qHdlLOtRcm
	 tyZjw11p2wn5J+u+myDGGxgxuW+g6N6nOgZb5LbFl6V+ChSP75gyRxFWkRDh8hSzGDLzj
	 ewyzoiBJ9Aeopporrteu223h6CMkSjVp7veUer6XKh75V4wD84JT0+KME3gIej0eVdH/3
	 LXepk5p3OichzTI/1GMn5xOP/K446d2WJSQqiXxBJCUTk526PR3xOusBp6QuFkziKVFnR
	 qOfZNLMKLdjmyeXQid2YrUgZ64BQRD8AEjAG3sI9hmEUaaZ/zYSUfD5IVtgAIOrL7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
	b=AybuLJBLNl3ONbiLOvRZSfJQn0SulpXjzzvQPcQq+6EX5c0gCRkFkNi7i/4BjPTYjYNB
	 MSFXDZVr3PwHr6oRQ2Hp4ekCLl3bvAaZrzbmJjCNWHZh7HgLWY2+e6cKOnPHxHknLTk3s
	 KI3DEPm+k1h1xiX/O4h4P6h8Di66+RRIBS7ZHBlUoo3+RlTK2KIcHcihtdJ10upHLNuSW
	 qXPE1LFdyK8apJ92i3u18I8SDV7QOHrKbkhY7zhm7Uf9vC2776mje4EWEZrkreBEGQS9T
	 HP9cgMSgVdj3JWgnVYb+u5kWGel5Z3x5vNi156Tt52p3yrnyZKx4MzbIATHUQP25ylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5U1Qp4H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C435C606A333
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C435C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5U1Qp4H
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAQL1464641
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QYv4VgIxpxY77XUsm8RZ6x
	Xc7WEughMjZItKxuGNSn0=; b=cSgKpf8mjIWBeaErwXMxpRKsBGEC9roBAuW0tb
	0NE2sC+oT7YJ3uJgrbX3Kyndpe/GovLwpoDBSVnjVn8vaRTA+I4tBXT/TweSgvcT
	tHLEC22KbMykS9l8YvJoPDppjb4IEFTusbi4lDr1dZ7/blSiCZMxuBifIYr/hhS/
	eZ6/fIWQFDQ5Apj5h9G7O2lz+uuVPXIrwhAPJiyZGQgbvDa6Z3gxDxXA7LFuC4qx
	lcRj6fi9WWlKcas8Vu60KjGCNYdk2zVRfFcXhXkcXjnul2gpzAYsNSpMiurYnWEc
	C0yCcD24lIA6TIwe+Yxx6fvjBQuuNX4nZbxBmpFHQPX+KyqQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s33ah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f586c53ab6so6067115ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 22:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921486; x=1798526286; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=i5U1Qp4HZlt/hMaz/8V1cr6h80kZTS1p9SKSw8ZDAB6VTdABsa27Ma8AMwacj8xkK1
         thtc+a8z9B54nMTB3j2d3jZX/VX96xMI3hN9GjGtC6eWojV/5ubQPONeusY5k6u/zroi
         LJV+6ElPUXTOOCor8mt/cMgTH5phSJ70X5s4yYrY1iLVkbsY6Ob2C8KBDOBaqLxe4JRE
         6H6W7itVr0zQxuKXU8IthC28rgFBNeDbjsjeLGc2g4aNqOWccJBcXZN/uGSnBTLpPBCG
         SkG/hQjKf9Ix/fPp61jvDIsN5MjLF13t1IqakoAHjj18vYBmDuctolUtkjuSe52WSH8S
         FgCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921486; x=1798526286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=07ZyABMqqopWTbCVkkj+cZBElXgfkBjnAbFheBpfnao+xbrarLWGZyIJGK1bHct3s+
         Q17tbWrYwJydvSzGOVoPXjogjqJ6Gewjl1fixBq2dX/jxFzargifl15LYpJCi+q7UFGI
         aLLYp2+L+wbEgExAM8gj/O/yR0ucPCSa8ylW7kx/a8BBUITfEBBGZplSBYt+JPjhM3yE
         PXx91r+hb5vf5RAOvVyFBm9g8XMGk7D+DJnwNavkjr8cpvHA6nSBl8+AwNBwsEoDXFsw
         UEEYJGRWZcXqdACkvY2KRgulONIqpC0r+OgbMCYZLzrRmEgl0ADakGBCZBukVgHTpWcz
         Sb4Q==
X-Forwarded-Encrypted: i=1; AL+hErEV16DMAmbElbgR9KijJ0gpsJ4Opise6IgWMr/0aY6lFofMypUsluLNgm6zZWr1mo8ci2lmgfKZsvN9O3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnWguBgdMLEYQRVgvpZ8LvtnAShjlDyQ5N1LKq7ikO15skZU1V
	6w1OcgDMGkRSOcI6qw0Kcq2s5ZoCZmhnwh+db43iWay+dY7r41PrV8l2gS8oLVhjPP/3MyOQpu9
	KCO/x/Ju7bv+6JxGSbFxX12dciZio37Ijs5KrhJ/DZht2IbHy8Xcr6DpDCvWUnYFuPXzMgAOZ5G
	k=
X-Gm-Gg: AZFdTZdXwqeiO2QtlUd4LNu7nIfrPt5OS+HGwyPshnffXoIbMrhx9iFu3ep5x/Rq7ha
	qYwTJ3lKHDyQwm0NJfrDI2HspPOrnepGKjOPXBGo8IyoYuI3mSZQ18uSZ6E7On8w5MS1eYw49d5
	S4NN1CKDwXykacOgvSWTVQQMFFdxrLeNqSBvnyfcHFswGBnzZCjzX7gJvrFTEhCP9RSbByPKyWn
	wHaG2pI8PeJQV9uhnc3RctIB5PjxfvmyHpVJSOZgBjqhpz0BOnz0tE+kpHbsfiEvuhsNFg1a8Jy
	BVbb1RL+pc7YCHza8nEeIAH9D9pODMWL5Pzaoky+kYw+HZZ9gMCAXidX0Xh+xhBdINEXO7dRYZk
	5YHOEQkYws6IE/KgyRmOPd4pqSSzHExGT5QjnqlGPfMdwCFJTTue2+1IYLsn04dXDKUQPGaIziZ
	c5HldLELqpIQ==
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678825ad.15.1797921485829;
        Mon, 21 Dec 2026 22:38:05 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678585ad.15.1797921484936;
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto Engine
 service
Date: Tue, 22 Dec 2026 12:07:42 +0530
Message-Id: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALYaKmsC/33NwQ6CMAwG4FcxO1uyjTAzT76H8dCNAk0EdMNFQ
 3h3BxcvxB6a/H/Sr7OIFJiiOB9mEShx5HHIoTwehO9waAm4zlloqY2SWgF7gp7bgBPBRAQxecD
 K18ZWFqk0Il8+AjX83tTrLeeO4zSGz/YkqbX97yUFEpwsK0cnRCfxMsZYPF9492PfF3mJlU36R
 +XZp3SmtK2VbYy3Gt0OtSzLFy7qvA8IAQAA
X-Change-ID: 20261021-ice-migrate-tee-svc-a5cd6959ae36
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=5642;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=N2jm/jGSeEYBuo/bhBh/Gv8qAHp9jXiV6mpXKRTrw6A=;
 b=bGtW+AQmg/Hr9x6x+UKFlBYqs7F9pw6lqyUuXIqbP8YaVHEqMHVqurbT0+/Vr5hvVX/nEORc5
 Ubxme8BmT5WDohZfWx9nLSVStlcrohjTf039efkJy72NqWGiQz4sFfy
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4PY18IcW1G12
 XzIsixE+RBwh+baoD+0g+X018FZsHWbQtmwobOKFOwe8ngKPGYLY5yus/ojlTG4PhFMgEhwSkFA
 /KS7U/5iWNN9CWkD7d+LtliWSI9Ot5wCEEErhGrmkpID2bSR07fN9BH6CjiicgJQAoOF2FtBKcy
 1mYnd0DSm1MVWBCone59w0qMVB/yvCShS0QSzGCd4FaU86XhHxJXO9ZVk2j3ZKRbvp19xqbgTnP
 4ZYn5e9kiz4H8qUctzh79ENk3v4plfuhFkT9UCDLUZM9ISWuSaM4mqDGLa9+fx6hLrFGFD9umY1
 XYenPo+1SxNJ8lrml0NJqQoKZt7Al/7Rp49IiWvlAtl25DlrXwBeYQIuPG+EblbcaapcnaCNnkH
 y9qLpb38dLlnMb2/TWatMzJ/2GscT2Bb6z0kysImJERNyFvle/by2ICXJzskLCl258S/DRoIhOC
 U4s/hKS5lMRwwtQt+hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2ToxGnlrxnic
 veBXuqVqBffbVliwpdGwtnrW6us5SZl2VNRjZGjJ9W2lZLcxFAWn/qogGjMgdeg6tRVglqhgDZ3
 CpIm/XX1HpCcL2bJuywT836dFoSZzbM=
X-Proofpoint-ORIG-GUID: aFyWhruKBFy_1VZ2dahYlLFGRPq3QOxu
X-Proofpoint-GUID: aFyWhruKBFy_1VZ2dahYlLFGRPq3QOxu
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1ace cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=_EMmJvYMAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MJGvSnhcwvcWZwP2DPsA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=emCv1hD2LFd8cNRmW21v:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
runtime to request programming of the secure interfaces on the ICE hardware
block.
    
This patch series adds such TZ agnostic APIs to the ICE driver for requesting
secure services from either QTEE or OP-TEE depending on whether an SCM driver
back-end or a TEE client driver back-end is available at runtime.

The ICE driver is an independent platform driver which polls on the
availability of a TEE interface (SCM driver) before checking if the ICE secure
service is supported by QTEE by querying qcom_scm_is_available(). The TEE
subsystem currently does not provide any equivalent function for querying the
availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
Thus, this series also adds support for a tee_find_device() function to the TEE
subsystem to enable drivers such as ICE to query the availability of a particular
TEE interface. Without the introduction of tee_find_device() the ICE driver
would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
dependent UFS/SDHC storage driver will fail to come online.

The TEE bus based client driver for ICE introduced in this series has an ABI
with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
This is because both TEEs implement logically similar drivers with the exception
that OP-TEE currently does not have Hardware Key Manager v2 support and so the
inline encryption functionality with OP-TEE is currently limited to Qualcomm
platforms with only Hardware Key Manager v1.

Validation:
This series has been validated by attempting file system encryption via the
fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
Rb3Gen2 device which boots with QTEE.

Merge Strategy:
All patches in this series except one touch Qualcomm firmware and soc drivers.
Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
to provide an Acknowledgement for this.

[1] https://ldts.github.io/qcom-buildroot/index.html
[2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
[3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
Changes in v3:
- Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
  directly exporting the required functions from ICE_TEE_SERVICE.
- Dropped patches 2 and 6 which introduced function pointer registration
  to qcom_scm and created circular dependency.
- Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
  modular builds.
- Fixed qcom_ice_tz_is_available() to use || instead of & which could have
  broken ICE on platforms with QTEE.
- Moved away from registering "optee" device on the platform bus via a
  tee_platform_device_register() API since it wasn't an acceptable
  abstraction and wasn't compatible with FF-A ABI.
- Introduced tee_find_device() function to the TEE subsystem to query the
  availability of a particular TEE back-end device.
- Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
  calls and double clearing of out_buf.
- Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com

Changes in v2:
- Merged the furnctionality of the middleware ICE service into the ICE
  driver as requested by Eric.
- Introduced tee_platform_device_register() to fix the issue of indefinite
  probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
  pointed out by Eric.
- Fixed type "Psuedo" in ICE TEE back-end commit.
- Fixed space based indentation with tab in ICE back-end Kconfig.
- Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
- Validate out_shm size everywhere in qcom_ice_tee.c
- Zero the memory holding the key when TEE invoke call fails.
- Check failure from qcom_ice_tz_ops_register() during probe.
- Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
- Always return 0 when qcom_ice_tee_probe() is success.
- Did not collect tags from Abel since significant rework undertaken.
- Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com

---
Harshal Dev (3):
      drivers: tee: Add tee_find_device() to check for a TEE dev
      firmware: qcom: Add a TEE bus based ICE back-end
      soc: qcom: ice: Migrate to the TZ agnostic ICE APIs

 MAINTAINERS                                |   8 +
 drivers/firmware/qcom/Kconfig              |  10 +
 drivers/firmware/qcom/Makefile             |   1 +
 drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
 drivers/soc/qcom/Kconfig                   |   1 +
 drivers/soc/qcom/ice.c                     | 142 +++++++++--
 drivers/tee/tee_core.c                     |  18 ++
 include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
 include/linux/tee_drv.h                    |  17 ++
 9 files changed, 604 insertions(+), 21 deletions(-)
---
base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

