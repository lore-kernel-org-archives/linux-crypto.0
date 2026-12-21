Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869058;
	b=uhRHtdU6PUQReibaNhl2v3WOmy7s9+10gOfteLSYSw1M3Cj5BlquOz1YvNQGM/Kj7h13
	 UeeGjeKsT9L3e3kra/Oq72JAH+RkA9XiSgS5A6XgAAehKz6Vda/A29LSaIpttiP31jYe7
	 ES3zapDDgT2X9HWEnCE/S7H8Bz8YJkmlnlcte02Jn0k/RjRLEBteulZNKBurbclFTvqGT
	 TeR8ELLDw5WbLALuFd/Xdvh7YbgJ+IWVzkMU8WT61ECFm3FFVRSPyCxU8BDv4QQiLlxuo
	 nU0pwJwaUnxenyvGn0jp9Egu0tXHHW5uBpterCqNcqQHlUDAcVxPmGatJiAXIxJyvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869058;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=zmKBk2wfd8hZZLJ1jtVDky1lccSgDbL2rqnGLTNrmH6q6xyQVlKRYqkDoLZ9bK0kK9b3
	 XAFfoML4keF6l1AkbVOx0Vk3Htufp7PgcAks5u0KYzbD0BPkiNjEl/1lYD5mcWk7cjs/n
	 2zQgBVo1DegaxJD31W0qqMmhoKN+YLaiHFAon0ziaB6XSQ1nGNeyvaY2qK29/MKMy8e4P
	 kXka9XKVF1+/iyE4fUDQ2x0xSuJzUhoSxsfoQItly0bGRBl2+nNnhwB2MAIt2SBW680nl
	 qlDNRJVxUCxM/ruLSAW0GtC+Cq1llczj9QZgBKtlK9VFpBKWSspM1Woy2qqMNNrVRMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eHbzaFf5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g4R4p6H6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95319606A688
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 16:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95319606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eHbzaFf5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g4R4p6H6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=eHbzaFf5Ur0IjHoJZgpPLTctX9y40sGiIuHlnS0MZlpHEZc1Hx+1QEQlZrZQEX0JWAHrk1
	l44kdtlHDL6Cm3hNVAHPZEyCecHPcMSWm9VPZtFolNo1cOsB9KxuJYuyKjSWEUK6Qikppa
	HtyyRHn52i06GKeZfxLnlFwPXmMg/PE=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-543-r1oYzrcLPvOzsLsWiYDQTQ-1; Mon, 21 Dec 2026 16:04:04 +0000
X-MC-Unique: r1oYzrcLPvOzsLsWiYDQTQ-1
X-Mimecast-MFC-AGG-ID: r1oYzrcLPvOzsLsWiYDQTQ_1797869043
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso3481094f8f.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797869043; x=1798473843; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
        b=g4R4p6H646lPQOcudIteNJlxQ/mcHNdUmO0EzPW9b+raGgeTdDNgCcME1S0Y4nGGTD
         SQzCpR3io/gstExsrNAzbj7LuqbqOjYWYmDyISvigiM/1GZ7hs36KW264YsohweECS4A
         T6S2NVhrwgXJEKVVGpBPXZ4fqLjL4tQSFFB6SPP5xdm5WZmmVFYUBD+iwMAMceWHj7VZ
         uBy3INr9bu8bq2WwbamYtvvG9WlmDyOFtegCnb1Zq7HZhlko0wQJbJOgYsaFk1Pr9X3q
         jNORmrQ2zSALvLR0/qEQl9TqK89YdfqVXRxguNsPKOj6aKp0V3vTu7gjZSxhCAf1AbG2
         yIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869043; x=1798473843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
        b=wi3oQuuT3WECLqdiVgAE3RL1PowABTd3+lrYuPmDXvLcQU4sHMrjVMuQ+3PLW7tsP0
         lLve1AHi9qbeKghFiF2Mf2gpGP9rc17sNxfqYZ1AKNdklWH4gRVvgM8iMjq01UK1W2Nf
         X2Dm3zlFnm9yceKnOO1wJCfA1al5viMTI/wm0AQxKo7qFw2YNmpUWQSzvLZu2pZpHkoM
         84KGc/xictC5n3MQ+R6oYuJGLwugugsDZaOo9JV8C1a/S3ErGM5V/pHca1rYk9eX0dO0
         V0eDeLKgMv2XnGcMN93Yd/rsJ/NvuLsLpJmhkaIF64CF+q85kf6KzLqDCXaefJd+pYjP
         PglQ==
X-Forwarded-Encrypted: i=1; AL+hErHSnyKeIk0DdTKIxf+mbEbMO6NVQUAKoAKgjWQsIhp4+xqmKfJEpu0PNiMI8yYgjvGIFoFEe+0DHTfqDCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJZMy7bcwVbdfN/LWIPmPYwpBgOKhURo/tsuE3U9ragsfJ76CK
	5sHrmtZ7G/wu9r6g0aKdI+lFn/vm4HrWFL/jZ9CjPELF/YTKk7ejUTaqdDHpsLu/Zrhi3vxMJL1
	XZ94PZYflnstyUFy7NVK0bOQJzKejb2B7NicQSPHj/gAtwZ0GpxG+OOJXASa1G91I+w==
X-Gm-Gg: AZFdTZcbdeeiShLaqy2vnbrNhl1mfd3Kbf1UhdPbCoOQdOxAYyYiQCdCRpQafgVsGXj
	dh7Eq0EuTEozltSoCs4g3qqS6itQ4jTJPnpFJiTvw9ijgYgK3ReXuuqV6HLA8f/cgPt7QRC1nGP
	VL1wCTbYXszbj3VM/Ch96deUKtKJ5mlY7upRtBCh9QC+quGANL/txkBhwj35shdmFoW8uWeTgjS
	+bt2CTGKztnZ9VmPYZ2A7EYnpsN4Gx/KcVPxzzbi1kFTZ1P20i0a97ZLVxuX3l4GmpolHIh1xc7
	hN7ysbyeXVNnLy1D+ZDU9N/uEiG29Bes6USPXFLpGgN3rxWHuXCdScbpn7FAKudrdJ/7oSxoSLJ
	AAonEYZHC+eJHVMLW11CjsICg53xh/HE68aAHVPGlM8BHUQC2znNFaw==
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706813f8f.50.1797869042640;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706765f8f.50.1797869042052;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm18326948f8f.17.2026.12.21.08.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:04:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yuho Choi <oss.patchbox@gmail.com>, g@redhat.com
Cc: Gonglei <arei.gonglei@huawei.com>, Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] crypto: virtio - Disable the data queue done work on
 remove
Message-ID: <20261221110339-mutt-send-email-mst@kernel.org>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
 <20261221155142.705582-5-oss.patchbox@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221155142.705582-5-oss.patchbox@gmail.com>

On Mon, Dec 21, 2026 at 03:48:42PM +0000, Yuho Choi wrote:
> virtcrypto_remove() cancels each data queue's done_work before it resets
> the device. A data queue interrupt that comes in between queues the work
> again, and the work then runs on the queues that virtcrypto_del_vqs() has
> freed.
> 
> Use disable_work_sync() so that the callback cannot queue it again.
> 
> Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>


this one makes sense.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
> Tested as described in the cover letter. Before this patch, unbinding
> the driver gives, 3 of 3 times:
> 
>   BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
>   Read of size 8 at addr ffff888004b44000 by task swapper/1/0
>   Freed by task 168:
>    kfree+0x129/0x3c0
>    virtcrypto_remove+0x2e2/0x470
>    virtio_dev_remove+0xb1/0x1e0
>    device_release_driver_internal+0x32d/0x520
>    unbind_store+0xdb/0xf0
> 
> With it, the callback no longer queues the work, 6 of 6 runs are clean,
> and binding the device again works.
> 
>  drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
> index ee83bf6568f0..65a941eef956 100644
> --- a/drivers/crypto/virtio/virtio_crypto_core.c
> +++ b/drivers/crypto/virtio/virtio_crypto_core.c
> @@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
>  	if (virtcrypto_dev_started(vcrypto))
>  		virtcrypto_dev_stop(vcrypto);
>  	for (i = 0; i < vcrypto->max_data_queues; i++)
> -		cancel_work_sync(&vcrypto->data_vq[i].done_work);
> +		disable_work_sync(&vcrypto->data_vq[i].done_work);
>  	virtio_reset_device(vdev);
>  	virtcrypto_free_unused_reqs(vcrypto);
>  	virtcrypto_clear_crypto_engines(vcrypto);
> -- 
> 2.56.1
> 
