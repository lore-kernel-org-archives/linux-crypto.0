Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050697;
	b=fZjnEMUcAsGhbcila74wFrasf9t/fuQflH/clqfDeA1gxJKaW/PWur0VRHjNKihmJMee
	 k7i9kJHhg72RVhWkSVSatYQNL9l+uXr7Dya45V6puE6jFr8HK9FO5Z5qOpURtJl1fTEw1
	 flM8iacusQbwDHSafNK4jGzkC9KdHiMb6EhBS0tTLAbScQmWdRsXWMk9hR7sgp7OMq+TR
	 5xtIwWFUbUkDhsCA8ZIxfYvo2SFdVWe0CJOt8YqD1cbQluN+j97HuZGsK1N3kia+w/Dk5
	 7qSyUll0ebJMEAGg2vldWXL7CYOaTWFeq5MoPW3b5yPFD1BBpBGr0CxOZ6IwxPB9CZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BbkLtxU+dPyQnBf4Xc7ZU2hPC0oFsDd3a9m+IIJrEVQ=;
	b=YpnwO6azobDnFzgJxO4BsZMXsERYWZcCnepgCwWSsmxWriDM6CWhNGfZMW0nBAXSOlg1
	 61Fm1niFUMctqEorp9FnznEWUgRSkOzcSSq+pnPLzBksgw1j7ZxKJaHDfkWtUckU7RB0V
	 jjUKodiqKSwMnRdw5bcFlIgtfIB2TiaBCMjXNntDvdDq/4Sv++yHi8gQxSHnQ3l/8vP0G
	 U5CIZWZtBLVrLbOKtzhCdaUdKMkZTlhM6UXOChMpSgJAfIdhCKvFgTlKkHKGh7Ld87uSr
	 o1peGdW0YGPgzKL/a8nN6f0E7z2vj2T4IDfkXTOwQg+3e8s2Ct90j11EgIwIAcKqLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lABhwH3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB15606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 04:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lABhwH3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D1B1F00936;
	Sat, 12 Dec 2026 04:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050697;
	bh=BbkLtxU+dPyQnBf4Xc7ZU2hPC0oFsDd3a9m+IIJrEVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lABhwH3ZOBLauKAgnUr+dkXAoHV8g3xZ7E7cMdjoaHxETGMe3bvWvuUtUjlBB7GsT
	 kFZmT3k3cACskUSY46sP8e1dJCKJNlBqMt0Pzum08EsZosZ0GS/cmyS0tLjFBtqTmb
	 Rp36WeS28mh3wT3aMXdeJ65Ufw222O0sYhie2He9Y6TC12BmTcPTP4C0dmwyNWW1jL
	 SueF7cTuTFGtJ77F5UvWuXgcO6ohTme4MtDe1X0ZJsuOibo/OD8lMAKxmd6MY4wOYb
	 5rBZEXlHi9df0U32rwyIlSBoZcX/bDQBJHhKITvDiDKflgwtI/mdwr8hPDWXjs3kGZ
	 5wBiF/Sq6pRuQ==
Message-ID: <sashiko-outbox-265020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: qat - fix use-after-free when reading
 cfg_services
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>, "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com, linux-crypto@vger.kernel.org, "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <tencent_B94B71053F7B906B60CE3A70A2E9D8AF3C08@qq.com>
References: <tencent_B94B71053F7B906B60CE3A70A2E9D8AF3C08@qq.com>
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
Date: Sat, 12 Dec 2026 04:44:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] crypto: qat: NULL deref in adf_cfg_sec_find() after dropping
  sysfs.lock
- [Medium] crypto: qat: config writers race with adf_cfg_dev_remove()
  via sysfs
- [Low] crypto: qat: adf_cfg.c reaches into private adf_sysfs.lock
--

commit 87f12fdc8f19b9cf41c69f43dea2544061dc88e5
Author: Lingfei Cheng <chenglingfei@foxmail.com>

crypto: qat - fix use-after-free when reading cfg_services

This commit uses accel_dev->sysfs.lock to serialize accel_dev->cfg
teardown in adf_cfg_dev_remove() against lookups in
adf_cfg_get_param_value().

> diff --git a/drivers/crypto/intel/qat/qat_common/adf_cfg.c b/drivers/cryp=
to/intel/qat/qat_common/adf_cfg.c
> index e2ef5284abef1..18443f4d8a506 100644
> --- a/drivers/crypto/intel/qat/qat_common/adf_cfg.c
> +++ b/drivers/crypto/intel/qat/qat_common/adf_cfg.c
> @@ -73,6 +73,7 @@ int adf_cfg_dev_add(struct adf_accel_dev *accel_dev)
>  		return -ENOMEM;
>  	INIT_LIST_HEAD(&dev_cfg_data->sec_list);
>  	init_rwsem(&dev_cfg_data->lock);
> +	init_rwsem(&accel_dev->sysfs.lock);
>  	accel_dev->cfg =3D dev_cfg_data;
>  	return 0;
>  }

[Severity: Low]
Should adf_cfg.c initialize and lock accel_dev->sysfs.lock?

In drivers/crypto/intel/qat/qat_common/adf_accel_devices.h, struct
adf_sysfs documents lock as "protects access to the fields in this
struct".  Using it in generic configuration code reaches into a private
sysfs field across all QAT drivers, including drivers that do not use
adf_sysfs, and contradicts that comment.

> @@ -131,11 +132,13 @@ void adf_cfg_dev_remove(struct adf_accel_dev *accel=
_dev)
>  	if (!dev_cfg_data)
>  		return;
> =20
> +	down_write(&accel_dev->sysfs.lock);
> +	accel_dev->cfg =3D NULL;
>  	down_write(&dev_cfg_data->lock);
>  	adf_cfg_section_del_all(&dev_cfg_data->sec_list);
>  	up_write(&dev_cfg_data->lock);
>  	kfree(dev_cfg_data);
> -	accel_dev->cfg =3D NULL;
> +	up_write(&accel_dev->sysfs.lock);
>  }
>  EXPORT_SYMBOL_GPL(adf_cfg_dev_remove);

[Severity: Medium]
Can sysfs configuration writers still race with adf_cfg_dev_remove() on
accel_dev->cfg?

cfg_services_store() calls adf_cfg_add_key_value_param(), and
state_store() reaches adf_cfg_del_all_except() and adf_cfg_section_add()
from the same devm_device_add_group() sysfs group.  None of these writers
acquire accel_dev->sysfs.lock or check accel_dev->cfg for NULL before
calling down_write(&cfg->lock), leaving the same use-after-free or NULL
pointer dereference unfixed during device removal.

Clearing accel_dev->cfg before down_write(&dev_cfg_data->lock) also
introduces a regression: even when adf_cfg_add_key_value_param() or
adf_cfg_section_add() already holds cfg->lock, adf_cfg_dev_remove() can
set accel_dev->cfg to NULL before blocking on dev_cfg_data->lock, causing
adf_cfg_sec_find() to reload NULL and dereference &cfg->sec_list.

> @@ -353,10 +356,17 @@ int adf_cfg_get_param_value(struct adf_accel_dev *a=
ccel_dev,
>  			    const char *section, const char *name,
>  			    char *value)
>  {
> -	struct adf_cfg_device_data *cfg =3D accel_dev->cfg;
> +	struct adf_cfg_device_data *cfg;
>  	int ret;
> =20
> +	down_read(&accel_dev->sysfs.lock);
> +	cfg =3D accel_dev->cfg;
> +	if (!cfg) {
> +		up_read(&accel_dev->sysfs.lock);
> +		return -ENODATA;
> +	}
>  	down_read(&cfg->lock);
> +	up_read(&accel_dev->sysfs.lock);
>  	ret =3D adf_cfg_key_val_get(accel_dev, section, name, value);
>  	up_read(&cfg->lock);
>  	return ret;

[Severity: High]
Does dropping accel_dev->sysfs.lock before adf_cfg_key_val_get()
introduce a NULL pointer dereference in adf_cfg_sec_find()?

Once sysfs.lock is released, adf_cfg_dev_remove() can clear
accel_dev->cfg before adf_cfg_sec_find() reloads it:

CPU0                                  CPU1
cfg_services_show()                   adf_remove()
  adf_cfg_get_param_value()             ...
    down_read(&sysfs.lock)              adf_cfg_dev_remove()
    cfg =3D accel_dev->cfg                  down_write(&sysfs.lock) (waits)
    down_read(&cfg->lock)
    up_read(&sysfs.lock)
                                          accel_dev->cfg =3D NULL
                                          down_write(&dev_cfg_data->lock)
                                            (waits for CPU0)
    adf_cfg_key_val_get()
      adf_cfg_sec_find()
        cfg =3D accel_dev->cfg (NULL)
        list_for_each(..., &cfg->sec_list)  <-- NULL pointer dereference

Any unprivileged local user polling the world-readable cfg_services
attribute during device removal can hit this regression.  If
panic_on_oops is disabled, the crashing reader dies while holding
cfg->lock, permanently deadlocking adf_cfg_dev_remove() on
dev_cfg_data->lock.

Passing the captured cfg pointer to adf_cfg_key_val_get() and
adf_cfg_sec_find(), or keeping sysfs.lock held across the lookup, would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B94B71053F7=
B906B60CE3A70A2E9D8AF3C08@qq.com?part=3D1
