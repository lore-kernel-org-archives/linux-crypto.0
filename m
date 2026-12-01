Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102540;
	b=MEjOP7hD9JMFE06grWHHAph38KqpCxV3t6IisSsDXcQNLSr7PFjBP6KbmNZQ4z7YP5Ir
	 tmVPrggnaGp2RFKzosD2XhzaMcjAn4SlEzlu4RDZVo2qRl8M0QmxuReIipjd3OGU9mLNz
	 ZwGmfmkx6y1QXkdBxZAHiXgvFN4qAsTG7gUPfJ5F/2P4ELL7cznv1PRYdq28uIszO08n9
	 r9sEuwp6tCRDX2CyhhpbptPnzH+D0uCz/bHmNwmtWG7bEdng2s8fnMTQnswRJFxhWLs21
	 LSTLWXcZ2pJt83g5nzkTFvY171zVTqPd0kO1dHy6vwUFdNyzCtHB/0CHTTnV1YNOUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
	b=p2K0bDdrRwSnYXeDxJdOz84n7hedLpJcZYMppPIuW9Y3ScDsMXbrz3sGzyqwZdGugusJ
	 3PmrHKgdjuF9TAV0fs2ihxPvrBu926OBqDEkJV9maGppSJDJOtDuwRAzoE7hc/Yk5UJTP
	 ixeVj+M8epMEkj2WwI8Lu/oP76PVnLBYji6Ll0CtJ7f+rjdXODCftqVLs45G2Jo2IAri3
	 9hdJAtbnoyeTuefNTv4EA8DgmRVerXsMZ3yKgbmKLIKP9JHa77W+idO60pISSc88yr/Gd
	 VqM6eKgCb72eqJCun85IAxJoqYaFMhfVNy31ihCHLjdvjau4Shhzo/LPxgbOwPc3RSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA6B606A325
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 05:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfhOdd9R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPL5u9UC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KtsY2784474
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 05:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=; b=KfhOdd9R/0Zv+9KS
	uCfmxwLaFZmIWWg6SPr6HWSVNK6mPhwcsl04HCpOq3rB9kmBbGJLH1AxWbvvFNvW
	zvS5DLKX0JlQh5azuP0rS5DmArLgo4P4slGlbfYQTgWf/2vJ1cREgykZneDl4bxW
	BxXYCaTQfuNR0Z4cT9Vr7LIj3Jscha/J5noJzqlytv/zjytrHWZEl2/dwlBEk0eQ
	EkgwrDlGZ48cucpo3ogJPjLDdHtSi7zC0Xb67bC7q8kwdojxAn8qXywiRjBtXYGe
	M1OKb565FKoN0KpSx0umq9JJnjy7oWREdMTRA/NgcVWr0iAO+NZdZr27+0KkMXO2
	O0D9lg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx2038-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 05:22:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so9381286a91.3
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 21:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102539; x=1796707339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=FPL5u9UCXSchvLRhgdZeAUGFFSrQQxqQF2B8XDw4Z5H0w7zeUChyUhutENZ47Gkmih
         d7Ibswry4APyS3EDZAn0zunk3UdMjVRxf64V1uC3cc/xpB46w3p4eOUP4C7B4Pra70/+
         9FpCI7dOeYO5WEm/uT4U8uk52v3FTrFoLE122O3tmTZwkbpwzwpdJb0zTGaLBl/Oqoiu
         BhlQreqcxtrtpa4GOOiwzEI8TUlb0utSl/ZYbp/TLtGFE1Hjmq3FAmG/v0I49Mb4Fnmt
         kjEQioPf6ZDCk/JFwJIyu17/r8myBTbgUwr9OuzVRAgdT73osrWQy3nz4ZmQj3g3s3l4
         jpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102539; x=1796707339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18eTXP+vviufa3bX8s3Lx2TBBFz51XfA3nUD+wRZHaM=;
        b=MKyFKel+u2m5vaDnk3Q7DqQmGUyfXS4nJX3F9T2yZa8u44DG1IG/9r6hCZYRtA9dno
         JOUEkiuq/E1DHI5wHlQWagYftJfdF+DTxUUVljqwmNsz3ByRLtW+RndqtoggjrfMz8X9
         GuJgOGZGxaHefKiksYEu15yIV4MOCvcr+uHA0D45nakxamp3voAseXtCjWTd7Aj0XYDF
         cVlQx0PpzR12M5ytaGlUNE95ACtabiCtSNKvdRwmQ64L9b2u9p3TfkrgNu67/yqWDjuU
         wxe2D2We/5HI7bml2v4fsY+gMkJK9WDE9CdrSKQRwgIR6lKBGH76GcY4dsEUGOV4HVvx
         LfDA==
X-Forwarded-Encrypted: i=1; AL+hErGSgkBYg4q9djXnuMkgCdP//CEhj0J0Nu2Boy4Q1MY+0wR+fj9UnAObSI8C/JDD9App/TsVpgyxfTtfIdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rNu+NUeAdEu4lSfv5BqJ+GjyGDgeCyIkkLjThNNrF6iy76XXz
	8vGK6OgzeMiC5JuppafDxRJ5knlQTgCd7U+sw9hlTDu/1JnOGGRpZM1X4KjAgDWFdOKwak88O+0
	13XTwK38ANmn3RUBPpqTn92f46mxOFEdbOwj/4pRTuwzB//kEOAtj+H2ETLWtzKprPno=
X-Gm-Gg: AZFdTZfpjjfO44LtDzc0vgKdqihUo8cTI0BYJWNu352ZBRutyiQOe2a9VaUOF6d6s7o
	8ZvbIbFtrqAJ/zHtzb52LZzln7rcsh82PhcFYZ7xVgPeM2Z/uDS6VXA1dJ+W7kfQ7sGvNyKvAZ9
	FD0m8/ctPcl5IQxvPMjaRY5+Crx5ftxhdhAcVlHnCHNhuciSne2AUmNHN2a9kTrcaPlJwlqFcoW
	IbdZg8eARct7PIIeur3iegsqqmD+euO/uWucnLqCULkn/KkMLnWnvx1Uy+pelEs/rZs0c0ig0L0
	fxsQpqa2L6q+L7I83zAVE3FOwhAAwLceR9PGmvmu043Qd+ZWrzxLa5Nhgf4p22gp3r82vCjDRfD
	vSuVrt7NtKwz3MZ+865Hf+XGwkEfNAiuNYJ4czpixP76U2i4jsDa92+wsJv8UMJtxxyIX+qN5f8
	cr8bw=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922665a91.39.1796102538933;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr34922640a91.39.1796102538468;
        Mon, 30 Nov 2026 21:22:18 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm19163855a12.13.2026.11.30.21.22.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:22:17 -0800 (PST)
Message-ID: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:52:11 +0530
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e598b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=w4HqlOmthcTj4KtnZRgA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Ld2UqeaNaCmOlorbLznvyqXd-tjXzNHq
X-Proofpoint-GUID: Ld2UqeaNaCmOlorbLznvyqXd-tjXzNHq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX978U2vO4pTVJ
 gUc/5F4WIfMaExYST1Xc1NSRbyYVdWlbCDTaebKFQcAQoMMkxhLdGbYNf2dlPLJ9VBlAAYvZANK
 l5ZzaoItXLqQKx9+x6yFyPVvr8teURI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX+ZwELDNu3mNm
 NzbGWSLkl+T32gdD6FnIp+WREx3WxnhkBzJRvD4ddUx6PFeBaIv/6O47+L0S3A6tjQmtKE+zKQ+
 WtpB1ezFxMFEKjk7UyKQKThl8xgHwon+EFM7x+DB2ohQQjY+nqmKvPH7gQqKtM6DL2I3KthH0zm
 SGnLYsySmJbdkWSgk9Uf7GfFiU0dYCQIYmnWMNPgl5gFK/9unYWqQ8OLHfoOuBz/cJTC8wsr4MD
 KAnqPjYrVKAYK+opVX6cEzOkOejpQGBAo44hTja01GOyo/v3+KBnEO1wugaU4vOSDfiUNV1Gpxz
 KJQv7qYgCFADA0SbitdAlla3hgsOjA+l4SGGXBCiw2MxFuSagYoYw69TbkH2MkiHqGbRVW1sVuy
 1fksxDJH8ttEMcu1Ih4SpcUAx5NpypzFeL06oLwku1fb+9Q6ePlSKgnTZANYDwkhlCPxWlOXz4P
 RqxE2HEXhkTYuVlZmsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010021

On 20-11-2026 16:59, Kuldeep Singh wrote:
> Herbert/Bjorn,
> This patch series fixes QCE on Shikra and targetted for v7.4.
> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
> backward compatibility.
> This series updates shikra fallback compatible and hence, both patches
> should go from same tree to pass make dtbs_check otherwise patches from
> individual tree will break dtbs_check checker. If dtbs_checker is not
> blocker, then patches can go from individual tree.
> 
> Bjorn, will you be able to pick both?

Hi Bjorn,

Can you please help in picking dt-binding and DT change through your
tree as there's dependency and both are R-b too.
Picking just binding change is making dtbs checker fail[1].

[1]
https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/

-- 
Regards
Kuldeep

