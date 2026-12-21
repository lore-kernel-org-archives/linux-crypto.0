Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842637;
	b=boudr6RrLsOoXKRpVu3T7fuJum7dqULKzY/Q0Qc4yaegMCMFtvwcQdsiv5vhBRecchy9
	 eXfPGrnmjXCd7YzXEN4jYIRXmcN1QeoBTbSx1DvjOKqn13j+DyXGPJkZp7MewYbvxVitB
	 jiz5W50XW6XNoMxARRdd7ykZpbfVmRB0vYkN+jBxFqdxHuELl3QapLJmxPpBf8K0+7Bxw
	 uL8R8r9oO4z2qoD/R79sRjZCI8Ox92YbZURAYmRocdBkKTWqdl5zlTa50qamxOOrpOvwf
	 nCZQu1+trzleg5/c6yoapb0sj36bYf9YZ7U8eh94FIteFi0o4YY3/H11dASeeTmmjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
	b=4r+D4VFKoU3gHLDhacbVkNF7IYX+bDTTpX0myhsWjxinqO5BKdSfMy7yq5UI2+dBYNkF
	 KcRJWvNmMI0SM4O+j+5fZB9+RU9HqPyIjnjh6TJjfYrcNKqNTYgFbkU0ygxrEDca4fpl6
	 B4TjX7d8IFcPfWFz9ty0Kd+4/LX1K3lC1QSoIH4cmKGat/mXgExIbSdZPhEmFw40nMY0c
	 +NHy8pyIfQOfIv9UmfikZA8UYOqUMr0LPrTUAKQadvqs4BMi8fpt2E523RwB6gpYKrYkQ
	 IEhRAPbdmqsOlZ9jRw5EG2U7Y2wn01stlH2DFoMwjJIi+TdXNncG4Odilr3vmAyYX8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Rqw6X/sW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF139606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rqw6X/sW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Js19Gh+g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p8aQ1846817
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:43:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=; b=Rqw6X/sWSRXtVh8F
	EV52jRebKP0iG42m1iHqZiJXfaVwAZd6G4w4B30ZVODGJZ6DJewMAYy0xWzbTyTo
	WZniMG3Cnxlgtmj34qmGc8f53DzT9Pt5f2JzUtDqRZumSPo6rute6/ziYGQv380I
	wwvatlD0XhJuuzFpoLJP9+Et2CgVl2NtQvSbCDQUShHfHRB6SCeQBIq7c8NSXAWp
	P5BXFIIGySwY2QtcnRWeA4KljXiYiXy11cHqMQXUvbUk4Mqq2NDlseR2MUzOM/rc
	z4p0gKihxMAkI2X/moIF4Klo+NKVP/kRs1VXz8QQjKI2JA0l2U0xeeUqvLU3OGmL
	ev+NOw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8ds6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:43:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71af31576so9606525ad.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842635; x=1798447435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=Js19Gh+gD7LDlNGD4juFez6J8nYnZVzPO4QbRfG9lLu/2jQO35VgWmsUmnV6OFqkAv
         ysws33/v7/JNrnQFmgJABXkBlIH46MXMRo+5zqVSkNzQHQ/HhvSIvgUbFQFulIJI32eW
         8Xl4p4GGvbU/sI+AIMJEY19l7rGnEhJ6t0v0cLOCPJLJsNqf1qxW2Md1D7jHkiGyohH2
         wAcJVutRkwlKNCYX8p55dr8hweHUXpNuL+uU2M0AAHEuU0YAogHInzUNYJLqQ7OuZtsd
         bB4BlpG04F2pGIUF9EscJBsYSPG6orZllTGP2gfjH+YEHJdHKsGy6wElC/8/nnraGYS8
         VGoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842635; x=1798447435;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJwwnVSe+Z55+jMNSeH2eSU60mI+UCB/irYgzkXDN8w=;
        b=C2d5iI/l5Zp9Fgtv4rGDswR20pgDJYFIwabUsBRbZrGFmWA+iKbRNO3y9gNyQr1UQK
         LnZmitcBKPIiNQ0eQTJIQW8cZ7b6WOOue9e2KkxXBj4UKIy3WcUFx3T6vn+3p2zFD2oB
         UcQpibq+qr0H3BkYYCwOHQd2vP/BBiVLYUG5BY4tNrbkqMmqdJAVvq8p4wR8Gs0d4o/G
         1RyeqgopAdBzu9QMRDzvUk/cuaQyG3ef0hRBwFtQdGhz6Sqe+RCDV9lZZXiI3QiVLYgT
         1eFxiZeYgv9F4I21yD52rHRrGArjo7Lu5EYQMXrboAhKLIKx0HYtScTz7Cl+D/SHQUfZ
         HxtQ==
X-Forwarded-Encrypted: i=1; AL+hErH1KRjllSzEwaKFeoqwY+wB/mpkFnF10CY5iY3mvprjtaarhnyFg1wczgbVN6mqrBbPI04G0pxz/Op86IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH+ypyFJqqpfp9HZwMbauHu2Rha2PnrOuOL58G/gL4qyyxX8o4
	Psz/Q7Du+OVRyk7F7+6LFsan5tUJEXUt6j0eM1LpVfpQxwjkNuTXifjOUyl2RkBItOaT3zTSreI
	+4WHqMRnTn5nK8rfdbbwDrkcvqoW/crqj3wUgZCKFXbPFqQsoxcLdE13pTMv77JWL/GY=
X-Gm-Gg: AZFdTZfZ0KXFqC2iv0SKph6KYzABRBHlAn1V1a/hMweZfahkoQhOy4qx9eCCmpQla7y
	04qlFn62Uk3CjMUrsRhF8s9ZoKK5seLOI8kJsI684zD63jXtJIW6KbbRfKFdriCkLPjBBo+zoXl
	RyA4l7eUFG/lERnP416W8JtnVPH7Fn1N8XSbW9GMceLDd3eMKaCDCZDhz75/81zX5UxocaaDTGz
	Ia5WXTEIFGx6johkzrqFAg8PLOgEaxZ/vfTOZO3DcXx9SWysDXsx45oQk/LSJAvahx8SrDkFBBw
	Xgr9jbboEPWUakl30kr8qylZ5JYweRrDCwSz+Pe8SsE2eF2aQ3sk/2WmeyycKlz1dj8bYWU7JPn
	7GToIqEs3DjB4bZQZqTAkAOwnVwV1oG/BbeZrgjn8f+d8bLNE1E9BPzXTUthLQDqh6Eoschx8wM
	usZhr2QzFGy50II6N3e7Nu2nlU+yqlRjmPZ2qa+RL4b0c=
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397845ad.43.1797842634968;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
X-Received: by 2002:a17:903:1ac5:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f590f1d88emr45397685ad.43.1797842634506;
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fef5bsm40224525ad.31.2026.12.21.00.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:43:54 -0800 (PST)
Message-ID: <dbce2749-383c-4cb7-afe6-4646863761e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:43:49 +0800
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
Subject: Re: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
 <ayFb5HwMU8YN4OKL@SMW015318>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <ayFb5HwMU8YN4OKL@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX/ij4gsKffE4H
 aEcF7qhc1dJdGkd+rQzVCt685lC4WY/nokOrtIznYZIvOQq+304C3vAWuEn14VESQsT0QzHgaOK
 tiqD0tPNnetpMF+KNdPfAvdg2jF2eW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX8jhpwqc39Hvg
 0e+l3JKXMAX18Xwj7/HrnswpGJF8iRFeHVeY0sQKbvHHmphZ0N4IyksRcHaMWCsO2wbFz2gingG
 pd+ZMOx5HvWnUBLi2myvRNdwmiQ9BNkQXNyTcudtvCV9UlqusYh2IW6Mt+qESxgvCc1Sun+5S1X
 Jgj2zRKVSXzJI4kMadE883PH2rYrT3YbKaeaIHGZudAcJMnHb1JN59djT6kVBeaaLoMQ2XfUxcD
 ClV1rov4a0X8Nsl7dFoHuQ2qGGhO9YHLFKHNKLJoxE8Dkp4hGGcKYK5m51TBXPwwXRsneML/HNR
 8MubS/SJfqx8hChcw6xY9imjX6siCFmUr5YYIPerRVeQO+eDJLaUj8eOppLxLlkabXbcChKce4j
 HpwMH8ZKF7bY/b0c++pYsFdwT/ECkXVdShb+KSXFA/Nh63V/aLHpTyXFDr+uFAaQcO5b4KRaLQs
 ZriwiRfkswRE3F28QEw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e6cb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=AtscxtZc88r5OfEIw9oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: hKzu8j7hB6f2QPo8sy35fLgrSH15FxzB
X-Proofpoint-GUID: hKzu8j7hB6f2QPo8sy35fLgrSH15FxzB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 11:25 PM, Frank Li wrote:
> On Tue, Dec 15, 2026 at 09:01:19AM +0800, Wenjia Zhang wrote:
>> The first issue_pending() call initializes a BAM pipe before advertising
>> its descriptors. Crypto6 needs pipe initialization before peripheral
>> configuration, while data descriptors must only be advertised after that
>> configuration. A client cannot satisfy both requirements through
>> issue_pending() alone.
> there are submit(),  prep_sg() should just do software descriptor work.
>
> you should do,  prep_sg(), config(), submit()  Or
> config(), prep_sg(), submit() for difference purpose.
>
> Frank

|Thanks. I agree that preparation should remain software-only. The v4 
candidate keeps prep_slave_sg() free of hardware initialization. QCE 
already calls dmaengine_submit() after preparing its descriptors. In 
BAM, submission queues the descriptor; it does not enable the pipe. 
Without the early configuration, the first hardware initialization 
occurs in bam_start_dma(), called from issue_pending(). Moving 
submission alone therefore does not provide an enabled pipe before QCE 
configuration. For the Crypto6 path, the sequence we need is: enable the 
BAM pipe -> configure QCE -> issue the BAM data event The candidate 
performs the optional idle-pipe setup through dmaengine_slave_config() 
during powered probe. Each request then prepares and submits its 
descriptors, configures QCE, and calls issue_pending(). The early setup 
does not advertise data or move MMIO into preparation. Thanks, Wenjia|

>> Add an optional peripheral configuration that initializes an allocated,
>> idle pipe without advertising data. Require sleepable context, validate
>> the requested direction and reject busy or incompatible pipe state. Take
>> the runtime PM reference outside the channel spinlock and release it
>> after configuration. Consume the optional configuration synchronously
>> rather than retaining the caller's storage.
>>
>> Clients that do not request early initialization retain the existing
>> behavior. The following QCE change uses this option for Crypto6.
>>
>> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
>>
>> ---
>> Changes in v3:
>> - Add BAM readback and publication-consistent direction validation;
>>    preserve ordinary slave parameters.
>> ---
>>   drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
>>   include/linux/dma/qcom_bam_dma.h |  12 +++++
>>   2 files changed, 102 insertions(+), 21 deletions(-)
>>
>> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
>> index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
>> --- a/drivers/dma/qcom/bam_dma.c
>> +++ b/drivers/dma/qcom/bam_dma.c
>> @@ -394,6 +394,8 @@ struct bam_chan {
>>   	unsigned short head;		/* start of active descriptor entries */
>>   	unsigned short tail;		/* end of active descriptor entries */
>>
>> +	bool config_initialized;		/* direction fixed by slave config */
>> +	enum dma_transfer_direction config_direction;
>>   	unsigned int initialized;	/* is the channel hw initialized? */
>>   	unsigned int paused;		/* is the channel paused? */
>>   	unsigned int reconfigure;	/* new slave config? */
>> @@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
>>   		val |= P_DIRECTION;
>>
>>   	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
>> +	/* Complete pipe enable before the client programs another device. */
>> +	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
>>
>>   	bchan->initialized = 1;
>>
>> @@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>>   		bam_reset_channel(bchan);
>>   		bchan->fifo_size = BAM_FIFO_SIZE;
>> +		bchan->config_initialized = false;
>>   	}
>>
>>   	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
>> @@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
>>   	pm_runtime_put_autosuspend(bdev->dev);
>>   }
>>
>> +static int bam_configure_channel(struct bam_chan *bchan,
>> +				 struct dma_slave_config *cfg,
>> +				 const struct bam_fifo_config *fifo)
>> +{
>> +	unsigned int size = fifo && fifo->desc_fifo_size ?
>> +			    fifo->desc_fifo_size : bchan->fifo_size;
>> +	bool initialize = fifo && fifo->initialize;
>> +
>> +	lockdep_assert_held(&bchan->vc.lock);
>> +
>> +	if (size != bchan->fifo_size &&
>> +	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> +	     !list_empty(&bchan->vc.desc_issued) ||
>> +	     !list_empty(&bchan->vc.desc_submitted)))
>> +		return -EBUSY;
>> +	if (initialize) {
>> +		if (!bchan->fifo_virt)
>> +			return -ENXIO;
>> +		if (bchan->paused || bchan->head != bchan->tail ||
>> +		    !list_empty(&bchan->desc_list) ||
>> +		    !list_empty(&bchan->vc.desc_allocated) ||
>> +		    !list_empty(&bchan->vc.desc_issued) ||
>> +		    !list_empty(&bchan->vc.desc_submitted))
>> +			return -EBUSY;
>> +		if (bchan->initialized &&
>> +		    (!bchan->config_initialized ||
>> +		     bchan->config_direction != fifo->direction))
>> +			return -EBUSY;
>> +	}
>> +
>> +	/* FIFO and initialization requests do not replace slave parameters. */
>> +	if (!fifo) {
>> +		memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> +		bchan->reconfigure = 1;
>> +	}
>> +	bchan->fifo_size = size;
>> +	if (initialize) {
>> +		if (!bchan->initialized)
>> +			bam_chan_init_hw(bchan, fifo->direction);
>> +		bchan->config_direction = fifo->direction;
>> +		bchan->config_initialized = true;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   /**
>>    * bam_slave_config - set slave configuration for channel
>>    * @chan: dma channel
>>    * @cfg: slave configuration
>>    *
>> - * Sets slave configuration for channel
>> - *
>> + * An optional peripheral configuration can initialize an idle pipe before
>> + * the peripheral is programmed. No descriptor is advertised to hardware.
>>    */
>>   static int bam_slave_config(struct dma_chan *chan,
>>   			    struct dma_slave_config *cfg)
>>   {
>>   	const struct bam_fifo_config *fifo = cfg->peripheral_config;
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>> -	unsigned int fifo_size;
>> +	bool initialize;
>> +	int ret;
>>
>>   	if (fifo && cfg->peripheral_size != sizeof(*fifo))
>>   		return -EINVAL;
>> +	initialize = fifo && fifo->initialize;
>>   	if (fifo && fifo->desc_fifo_size &&
>>   	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
>>   		return -EINVAL;
>> +	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
>> +	    fifo->direction != DMA_DEV_TO_MEM)
>> +		return -EINVAL;
>>
>> -	guard(spinlock_irqsave)(&bchan->vc.lock);
>> -
>> -	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
>> -		    bchan->fifo_size;
>> -	if (fifo_size != bchan->fifo_size &&
>> -	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
>> -	     !list_empty(&bchan->vc.desc_issued) ||
>> -	     !list_empty(&bchan->vc.desc_submitted)))
>> -		return -EBUSY;
>> -
>> -	memcpy(&bchan->slave, cfg, sizeof(*cfg));
>> -	/* Do not retain the caller's peripheral configuration storage. */
>> -	bchan->slave.peripheral_config = NULL;
>> -	bchan->slave.peripheral_size = 0;
>> -	bchan->fifo_size = fifo_size;
>> -	bchan->reconfigure = 1;
>> +	if (initialize) {
>> +		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
>> +		if (ret < 0)
>> +			return ret;
>> +	}
>> +	{
>> +		guard(spinlock_irqsave)(&bchan->vc.lock);
>> +		ret = bam_configure_channel(bchan, cfg, fifo);
>> +	}
>> +	if (initialize) {
>> +		pm_runtime_mark_last_busy(bchan->bdev->dev);
>> +		pm_runtime_put_autosuspend(bchan->bdev->dev);
>> +	}
>>
>> -	return 0;
>> +	return ret;
>>   }
>>
>>   /**
>> @@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   	struct bam_chan *bchan = to_bam_chan(chan);
>>   	struct bam_device *bdev = bchan->bdev;
>>   	struct bam_async_desc *async_desc;
>> +	struct dma_async_tx_descriptor *tx;
>>   	struct scatterlist *sg;
>>   	u32 i;
>>   	struct bam_desc_hw *desc;
>> @@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>>   		} while (remainder > 0);
>>   	}
>>
>> -	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
>> +	/*
>> +	 * Once published, desc_allocated prevents an idle initialization.
>> +	 * Recheck under the same lock to catch configuration before publish.
>> +	 */
>> +	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>> +		if (bchan->config_initialized &&
>> +		    direction != bchan->config_direction) {
>> +			list_del(&async_desc->vd.node);
>> +			tx = NULL;
>> +		}
>> +	}
>> +	if (!tx)
>> +		kfree(async_desc);
>> +
>> +	return tx;
>>   }
>>
>>   /**
>> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
>> index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
>> --- a/include/linux/dma/qcom_bam_dma.h
>> +++ b/include/linux/dma/qcom_bam_dma.h
>> @@ -6,6 +6,8 @@
>>   #ifndef _QCOM_BAM_DMA_H
>>   #define _QCOM_BAM_DMA_H
>>
>> +#include <linux/dmaengine.h>
>> +
>>   #include <asm/byteorder.h>
>>
>>   /*
>> @@ -41,12 +43,22 @@ enum bam_command_type {
>>    * struct bam_fifo_config - Per-channel descriptor FIFO configuration
>>    * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
>>    *                 current size. Configure before initializing the channel.
>> + * @initialize: enable an idle pipe during configuration, without a data event
>> + * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
>> + *             DMA_DEV_TO_MEM
>> + *
>> + * Early initialization requires an allocated, idle channel and sleepable
>> + * context. Reconfiguring a pipe for another direction requires releasing it.
>>    *
>>    * Pass through dma_slave_config.peripheral_config with peripheral_size set
>>    * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
>> + * This peripheral-only configuration preserves ordinary slave parameters;
>> + * configure those separately without peripheral_config.
>>    */
>>   struct bam_fifo_config {
>>   	u32 desc_fifo_size;
>> +	bool initialize;
>> +	enum dma_transfer_direction direction;
>>   };
>>
>>   /*
>>
>> --
>> 2.43.0
>>
