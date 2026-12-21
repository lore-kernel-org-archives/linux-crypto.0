Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869092;
	b=mV9cJv5BSLy3l+O7LcUIgIlXlZxkiamMEQfhfrPD7H8ADRc7o2R/ecCvUTlLzPcg6lrN
	 4bgzzWg95tjGD8mnwNKP8v59G4vgI/a6JtzSYxVKyB67Rd1Dv9qx0hkX2S08rrchZvVef
	 ajdDiuBzw4fkBGVcSCYbQBeUkusLA5Kr7tLhVndCB4QYY0477ZsHASfyqvwAoXrS7CgJJ
	 4s8HrSxwrJzCxwfnig6aDeG33DbAIBr5rzVz+Ix/h6PUCOypQdxscMgyk4gUTgc8Tpdot
	 Z8I6IdxjVQUFKtFl+IaX+j2z5EZeR8ntEyWwvCEsCzAWbSswTwviqsHxlMzguJJiq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=glXrztTKFsneqZUoUE2tUAd22hCTl5/rrTmLfYH0XM8=;
	b=vKZLljGGSxzi7/3VDiXvdgESIby5T6oLOBoagR8CHvA6NqpuPDBVuLlxbBZvG2/cLXos
	 k4mIROqKFffe6eImGVpJQykYcYIdCuGavA/mHlAYiuBoj1fyHurMyPm9hk9R+Vm7Nzp4s
	 QutRqUvj+G9/7dGpjo1jzI9dtTRg7OjbNdRRU5BMZF6rlktkvuq32sCauM+5LRAAgkWdS
	 nlbvmeslWz/hXwn4KmUQgpFftGaoTuCWzTnT0xgqtoi0DNVdHik93WKHqUXtKoD5Kx3R/
	 wn8P8+XliJWAJmOnZuFa9sJxRbfNR+LPX6DMq5Ejymp8Sjgt+jQEBV2+CrySRSvyw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTXWMWEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F235606A31A;
	Mon, 21 Dec 2026 16:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTXWMWEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439C11F000D9;
	Mon, 21 Dec 2026 16:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869092;
	bh=glXrztTKFsneqZUoUE2tUAd22hCTl5/rrTmLfYH0XM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTXWMWEuZrn16d9iyuOTBEgYsSvxbAk9YK8Vk2g/ihH7tBucs4Y4MN+V6yYW6lzmo
	 u+f42qUezXCrYWrG8Vyd8lI8IkYFTPDzrTPr6O7hLa6+Wz1gzDuOHcvLd5BU26yaqH
	 YJMBynIQgCGgZGcEtaZn6wZ5yiuPTH9sftEOds8OOJ+q1UjXczDL5aIW899qin2CQ1
	 AxCnI8laIBu+ygEJoI0tnf2c12BXHXxmr0KAP7YVoaeY2hDCVhIqJkjL2Bzj5crYM2
	 hD1fK/hMksAhjxLASc2bto+ZWXSmNozb/obKQez4hWYclPARTfjspXH3kei3PY7yIG
	 p5FFTULq2KkfQ==
Message-ID: <sashiko-outbox-281913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] crypto: virtio - Disable the data queue done work
 on freeze
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>, Gonglei <arei.gonglei@huawei.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Jason Wang" <jasowangio@gmail.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>, "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, "David
 S. Miller" <davem@davemloft.net>, wangyangxin <wangyangxin1@huawei.com>, virtualization@lists.linux.dev, linux-crypto@vger.kernel.org
In-Reply-To: <20261221155142.705582-6-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
 <20261221155142.705582-6-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 16:04:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: virtio: virtcrypto_freeze() disables done_work before
  engine stop
--

commit 528cb33c6ae76256df088a49b743fb98742f68d5
Author: Yuho Choi <oss.patchbox@gmail.com>

crypto: virtio - Disable the data queue done work on freeze

This commit disables each data queue's done_work in virtcrypto_freeze()
before resetting the virtio device.

> diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/=
virtio/virtio_crypto_core.c
> index 65a941eef9569..915b2b44ba559 100644
> --- a/drivers/crypto/virtio/virtio_crypto_core.c
> +++ b/drivers/crypto/virtio/virtio_crypto_core.c
> @@ -520,8 +520,11 @@ static void virtcrypto_config_changed(struct virtio_=
device *vdev)
>  static int virtcrypto_freeze(struct virtio_device *vdev)
>  {
>  	struct virtio_crypto *vcrypto =3D vdev->priv;
> +	int i;
> =20
>  	flush_work(&vcrypto->config_work);
> +	for (i =3D 0; i < vcrypto->max_data_queues; i++)
> +		disable_work_sync(&vcrypto->data_vq[i].done_work);
>  	virtio_reset_device(vdev);
>  	virtcrypto_free_unused_reqs(vcrypto);
>  	if (virtcrypto_dev_started(vcrypto))

[Severity: High]
Can disabling done_work before stopping the crypto engines leave
engine->kworker alive across virtcrypto_del_vqs() and cause a
use-after-free on data_vq?

Each data queue's crypto_engine sets retry_support, so submitting a
request sets engine->busy and only crypto_finalize_request() from
virtcrypto_done_work() clears it.  Calling disable_work_sync() here
cancels queued done_work without running it while requests are still in
flight or newly completed.

CPU0                                CPU1 (engine->kworker)
virtcrypto_freeze()
                                    crypto_pump_requests()
                                      engine->busy =3D true
                                      virtqueue_add_sgs()
  disable_work_sync(&done_work)
  virtio_reset_device()
  virtcrypto_free_unused_reqs()
  virtcrypto_dev_stop()
  virtcrypto_clear_crypto_engines()
    crypto_engine_stop() -> -EBUSY
  virtcrypto_del_vqs()
    kfree(data_vq)
                                    crypto_pump_requests()
                                      spin_lock(&data_vq->lock)
                                        <-- use-after-free

When engine->busy never clears, crypto_engine_stop() stalls for 10 seconds
per busy queue and returns -EBUSY, so crypto_engine_exit() skips
kthread_destroy_worker().  virtcrypto_del_vqs() then frees data_vq while
engine->kworker can still lock data_vq->lock and access data_vq->vq.

While engine->kworker is still running, virtcrypto_free_unused_reqs() also
detaches buffers from data_vq[i].vq without holding data_vq[i].lock, and
virtcrypto_clear_request() leaks per-request buffers without finalizing
the requests.

Unlike virtcrypto_remove(), virtcrypto_freeze() also calls
virtcrypto_dev_stop() after disable_work_sync().  Stopping the device
and its crypto engines before disabling done_work and resetting the
device would avoid tearing down data_vq under a live kworker.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221155142.7055=
82-4-oss.patchbox@gmail.com?part=3D2
