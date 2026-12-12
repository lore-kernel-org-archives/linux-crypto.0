Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071927;
	b=zExyjcKa7z7NzIf0zOd4ylACNA9NRNiZQ6Vl/9OZw2hbi0RxXzPXOpb7JISRdW0pJdWC
	 qpS6WW0Rp8wd5NRMKXL1fv7jQvu3SWfkzt79OGvkHT8kTSzygt8SoqzYgv+RNN9/IeySI
	 6eTo25NXlSex4Iw65Cnff4lzN9Sq2S3qBTTsU9gn0pzZ/REqqJge+w2e784Ee8L50efmJ
	 zwxkwjwr3BiJnijasp2YQxpQIQx3VXB45kYFjU8JBO8Ujw2iIJbgbiGRafJEjSWCtKyDO
	 zWDC70Djkp4HmbZOZkNyaQPgA3UYPuv9X9ht6GfZcTrpAoL8cfHgfaiXQjtUe4glTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L7CpCEhNe2c2Poyv6QtwxEi4Ao9crm7jp38KZxXDGhY=;
	b=jhFu7OhPOllBzOO+8DfTUAHmWgy4kb4i0tKVhw6Xwdev7T621Y8OmXUxOPrGWCnQm5qT
	 c6yFYLOUz/rH0O04KVRndcZvFZkOVclVOOw+f23ChkdrNwYrYtBAcZaQlzWdSQ2LeEvhf
	 iw5Dn0LHyq6sBNMaQUgBwn0+Dl9R+GMkkp9JS5br8trEqD3QPBPDnIrYjT/y2BnFIcc3q
	 oVyrznxZfPQgjymCTRhyHwhuSJ9cNsF0DMSZzX3losqRe93Ua7Dge7n/o/fy/mbitdkJV
	 s/Fo5QXRxxqAx63R0dUDo0VQHsHXOMQvzDZcDLzjD1MaJgCYSJ8B08qnK8sHnut9xcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3FXamHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E81C606A31D
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3FXamHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC59B1F01562;
	Sat, 12 Dec 2026 10:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071927;
	bh=L7CpCEhNe2c2Poyv6QtwxEi4Ao9crm7jp38KZxXDGhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3FXamHvF7sKK/p0i/uAf5GBmTk86ZR066DO9BkmVzKgx0C7cE23boNR8jmcU+bPF
	 KIWKtFZrkogErU5+i1vyHi1uwgaa9M4bZM1/m+2+ZNXBlHaMk+PKYOkqQaAbNbIgAH
	 0qxi9cz5VAQ3nNUoP+gvKjunbQv+z1cTw0jZ8ZwM28lXpaR5IJqjtYy86vYOADB0ZO
	 gkNa8hn+bQiSqAJFY9M8n6ZbCeOMEYVKMm6nd5UE3eaRakAB4pJslqUiAMK7harZio
	 wGOlabsgUcJtJV8pXe5cgE6TGOSSawYiqmn5X/VabYh9dNgRoN4l6bVpqqp14cCsgz
	 tkLmvvvS3yKPQ==
Message-ID: <sashiko-outbox-265410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: qat - fix configuration use-after-free
 during removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>, "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com, linux-crypto@vger.kernel.org, "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <tencent_42C1EBF089D261FFF3F4C5D9FC084312830A@qq.com>
References: <sashiko-outbox-265020@kernel.org>
 <tencent_42C1EBF089D261FFF3F4C5D9FC084312830A@qq.com>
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
Date: Sat, 12 Dec 2026 10:38:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: qat: slab UAF of dev_cfg_data->lock in
  up_read()/up_write()
--

commit 01a010076bc6fad583c4a0d6f520ccd86be972b0
Author: Lingfei Cheng <chenglingfei@foxmail.com>

crypto: qat - fix configuration use-after-free during removal

This patch adds a cfg_lock rw_semaphore to struct adf_accel_dev to
protect the lifetime of accel_dev->cfg during device removal.
Configuration accessors acquire cfg_lock to capture accel_dev->cfg, lock
cfg->lock, and then release cfg_lock before using and unlocking
cfg->lock, while adf_cfg_dev_remove() clears accel_dev->cfg and frees it
under cfg_lock.

> diff --git a/drivers/crypto/intel/qat/qat_common/adf_cfg.c b/drivers/cryp=
to/intel/qat/qat_common/adf_cfg.c
> index e2ef5284abef1..9b0ea80ac97c9 100644
> --- a/drivers/crypto/intel/qat/qat_common/adf_cfg.c
> +++ b/drivers/crypto/intel/qat/qat_common/adf_cfg.c

[ ... ]

> @@ -126,16 +148,20 @@ void adf_cfg_del_all_except(struct adf_accel_dev *a=
ccel_dev,
>   */
>  void adf_cfg_dev_remove(struct adf_accel_dev *accel_dev)
>  {
> -	struct adf_cfg_device_data *dev_cfg_data =3D accel_dev->cfg;
> +	struct adf_cfg_device_data *dev_cfg_data;
> =20
> -	if (!dev_cfg_data)
> +	down_write(&accel_dev->cfg_lock);
> +	dev_cfg_data =3D accel_dev->cfg;
> +	if (!dev_cfg_data) {
> +		up_write(&accel_dev->cfg_lock);
>  		return;
> -
> +	}
> +	accel_dev->cfg =3D NULL;
>  	down_write(&dev_cfg_data->lock);
>  	adf_cfg_section_del_all(&dev_cfg_data->sec_list);
>  	up_write(&dev_cfg_data->lock);
>  	kfree(dev_cfg_data);
> -	accel_dev->cfg =3D NULL;
> +	up_write(&accel_dev->cfg_lock);
>  }
>  EXPORT_SYMBOL_GPL(adf_cfg_dev_remove);

[Severity: High]
Can kfree(dev_cfg_data) here cause a use-after-free on dev_cfg_data->lock
in a concurrent up_read() or up_write()?

Because the configuration accessors drop accel_dev->cfg_lock before
calling up_read(&cfg->lock) or up_write(&cfg->lock), adf_cfg_dev_remove()
can acquire, release, and free dev_cfg_data while an unlocker is still
finishing __up_read() or __up_write():

CPU0                                CPU1
adf_cfg_get_param_value()
  down_read(&accel_dev->cfg_lock)
  down_read(&cfg->lock)
  up_read(&accel_dev->cfg_lock)
                                    adf_cfg_dev_remove()
                                      down_write(&accel_dev->cfg_lock)
                                      accel_dev->cfg =3D NULL
                                      down_write(&cfg->lock)
                                        lock(&sem->wait_lock)
                                        set RWSEM_FLAG_WAITERS
  up_read(&cfg->lock)
    __up_read()
      dec RWSEM_READER_BIAS
      sees RWSEM_FLAG_WAITERS
                                        rwsem_try_write_lock() succeeds
                                        unlock(&sem->wait_lock)
                                      adf_cfg_section_del_all(...)
                                      up_write(&cfg->lock)
                                      kfree(cfg)
      clear_nonspinnable(sem)
      rwsem_wake(sem)  <-- use-after-free

Acquiring and releasing an embedded rw_semaphore does not wait for a
previous holder to finish waking waiters in __up_read(), __up_write(), or
rwbase_read_unlock() on CONFIG_PREEMPT_RT.  Once CPU0 decrements
sem->count, CPU1 can take the lock and free dev_cfg_data before CPU0
accesses sem->owner and sem->wait_lock.

The same race affects the other accessors that release cfg_lock early
(adf_cfg_add_key_value_param(), adf_cfg_section_add(),
adf_cfg_del_all_except(), and adf_cfg_dev_dbgfs_add()).  A concurrent
sysfs read via cfg_services_show() during device removal can therefore
still hit a slab-use-after-free and corrupt heap memory or panic.

Keeping accel_dev->cfg_lock held until after up_read(&cfg->lock) or
up_write(&cfg->lock) returns (or reference-counting
struct adf_cfg_device_data) would prevent freeing the lock while an
unlocker is still using it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_42C1EBF089D=
261FFF3F4C5D9FC084312830A@qq.com?part=3D1
