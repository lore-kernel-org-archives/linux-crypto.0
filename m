Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050015;
	b=vxzeA+x/hM7fs+AVhPIuUNDjYPX/GQ1aU/ISwdsy5Lda+aBeHbFNTHsD+1HAETYmy3J0
	 m5r4mfqjQUJwLuQ6LE/GgNGhEfzX7JRX+BmHcxoHS+XV03Wmtbws6qbsmcF2yamNBYKob
	 acMvBIpZ1JYKhOfSivIJRsCe8QEk/n3262eshU7dgX4bIM/V4Cj1sllT6JUqYtGqBxvLk
	 UqA1H55ud4mShAjKAp+Sj/XM4vzbYd2cPeCOKUMcHnjwV5Chjv+2lGbaXMNV1u6XOEM/9
	 RruaJZM6O35AvBF5aViFODr8LU7IOKs3rfpy8UqmbP0C7QYdJ6bcHwPRPecAsRbhSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050015;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LZidPX8/mQdBFP4ujjypU+fGEAv5Sa70ClEaqnFtn5Y=;
	b=EjaOyRHBcsr9p48qVNRDE2k4aQ66RuLNVedluzmFk85z8cG4seKe3FBcwgRNCR7+3ssG
	 BEPcCSigA0esP7dbi+2N3RQwOO45aD230i5bTW9COKQjxKQiuvp2gzpH2Qqkyk+mg5Hc0
	 gG7MSAoVWT7Y1PPKD669eZifDRaUjujgwyUHcDqILGu3t6NCBcbbgKUPnhgNxxkpKcJhT
	 r/yY12ZRP1TLbNLcHXvgWgUJUUbS9yCKqMoCA1qm+c/qqAMt1Van4cRQ0IBWp9HlCTIr+
	 eB2BzpCrl2oJ4lvpcq3mp8lrSq5L14M9X23/WY1eT/aOFem04+cek9z1M0f9SDhMhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pGP8X1Ex;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DD0606A31A;
	Sat, 12 Dec 2026 04:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pGP8X1Ex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797050003;
	bh=LZidPX8/mQdBFP4ujjypU+fGEAv5Sa70ClEaqnFtn5Y=;
	h=From:To:Cc:Subject:Date;
	b=pGP8X1Ex8y/+Z0Xw5vTZR0eK0wWcyryUidk8LnId7L8bMtJouq4sT1OaRLaP3LesG
	 6ZwwR4kpDWfOWBzv5k1rX1hh2Vzg+FzCFaGFM3KmPDhpEtUQJXirUV1idp0f9BhX//
	 zWmfCxH2SaS/jNOcE6zSWAj+zjcD+SzeDI/jnCqI=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 854B7654; Sat, 12 Dec 2026 12:33:20 +0800
X-QQ-mid: xmsmtpt1797050000tdiicl92v
Message-ID: <tencent_B94B71053F7B906B60CE3A70A2E9D8AF3C08@qq.com>
X-QQ-XMAILINFO: NMSHCeFjyxDuOOFgPejQyWFks97ZNDPhAufxabU86zL+Z3Nh4oUcma7xrVqf79
	 8kV1N/4GZyPmOaCwUjhMidwLL57uVoXLnS9NhEn+qLXNm3C5hu68CpRh1pp8oq6WT0e/YQu59wvv
	 nyWf8TlXTPqC2/21e4k4hRH60sdkn2ebw+QPsM+RtL6vDbmTxgJ/2J27NIrYtX84oi7yUM38f7ir
	 2fFXwZlHaNPArfarXUw+R8aSxz2dI4j+E4f8SZv+w7TnVH72gaJO4GoRk5KX6b3Gi4P8q9yWAuqD
	 VWszCKuGS/PL4vKkz4KJikaIZFppLy7u19u15WtCI7/YCsKG8pLAYba59G9bOXzhUYqb3MQtfoeA
	 aGymCtTxZK9VRzgsNi61N0t1rAK6QUVQqV6dP/ubM5LyXPTNLBJWDAh+3DVucrkv59KupBuiQORV
	 Bnj7i80NzqrFdaEex/ieHJjXQc4ps1t5fTXEG+7CHKT8mfBSoVU3RqaSF+YRuf+RqnF5ChsOEyuF
	 jL+bW6UPWbDx59HnmlM/7+7dMgK4WYXbVrW79M2KNMEdCjiMGbukgsHBVwKemKzZyy343/W465xJ
	 iNRxWEV3MeD1DMPwT8InYS21P0AUjCWTloQB+Tvne026tH1Mt96vPngYamWN8SJfGYTWfFG5tZhp
	 h9B+L5T6Em0mNHCd9Pz9DnMCXRkqmZ0NTA48B3Tli4ygDCO22Z4+t5ulCQfoBlXjfcUu765DtXLk
	 TbjOJG6kBgt2N17O+b7+kPtxAVKaqR30PlGOHXbkQ4HIO1quwc+aZD3oF084uWsO0oPRmXNherH5
	 mlFUCWsZkXwYogidsRwCO77e1yu635zS8xnP6LgdNX3oaLBR5y+LBf2BUGd1u06hJP3uwTJzOEJB
	 ii8PeG4TNr8olwbofGTp4nQpiDUIDxFsEbIsE4RgOryWo79yavITwY135xL7hrTcllu4wRiYAcsI
	 JHoTLcVEPShUdxPaLA6jH3OeykjCsIpz1jWBNneK6gs9afSzk1xuTk6epgFNqLONAMaBWWax0wjh
	 AaNJHqFM5euorpm0v2ASWJtEv9VrcdqkL3g+emJNRYHuf3HeaKgJn1jhwFVfi8pJZqdRXW9EqMmF
	 xYF3x953xvOoowYp+795MFY+Z1gw==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	stable@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] crypto: qat - fix use-after-free when reading cfg_services
Date: Sat, 12 Dec 2026 04:33:15 +0000
X-OQ-MSGID: <20261212043315.232504-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The QAT driver registers cfg_services with devm_device_add_group().
The attribute remains visible until after the driver's remove callback
returns, so a read of cfg_services can race with adf_cfg_dev_remove().

adf_cfg_dev_remove() frees the configuration before clearing
accel_dev->cfg. A concurrent call to adf_cfg_get_param_value() can
read the stale pointer from accel_dev->cfg and try to acquire the
lock in the freed object. KASAN reported the following error before
the kernel panicked.

  BUG: KASAN: slab-use-after-free in down_read+0x9d/0x300
  Call Trace:
   down_read+0x9d/0x300
   adf_cfg_get_param_value+0x48/0xc0 [intel_qat]
   cfg_services_show+0xfb/0x1c0 [intel_qat]
   dev_attr_show+0x4d/0xc0
   sysfs_kf_seq_show+0x159/0x280

Take accel_dev->sysfs.lock for reading before fetching accel_dev->cfg.
If the pointer is NULL, return -ENODATA. Otherwise, acquire cfg->lock
before dropping sysfs.lock so that removal waits for the reader to
finish.

Hold sysfs.lock for writing while clearing accel_dev->cfg and freeing
the configuration in adf_cfg_dev_remove().

Fixes: d4cfb144f605 ("crypto: qat - expose device config through sysfs for 4xxx")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested as root on Linux v7.4-rc6 (292ac9b693fa) with CONFIG_KASAN
and a synthetic PCI device. A kprobe widened the race window. All
three runs with the unmodified driver reproduced the KASAN report
and panicked.

One run with the patched driver completed without this KASAN report
or a panic. That run used a different kprobe location and ran the
reader in the background.

Testing did not cover physical QAT hardware or unprivileged users.
A reproducer is available privately on request.

 drivers/crypto/intel/qat/qat_common/adf_cfg.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_cfg.c b/drivers/crypto/intel/qat/qat_common/adf_cfg.c
index e2ef5284abef..18443f4d8a50 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_cfg.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_cfg.c
@@ -73,6 +73,7 @@ int adf_cfg_dev_add(struct adf_accel_dev *accel_dev)
 		return -ENOMEM;
 	INIT_LIST_HEAD(&dev_cfg_data->sec_list);
 	init_rwsem(&dev_cfg_data->lock);
+	init_rwsem(&accel_dev->sysfs.lock);
 	accel_dev->cfg = dev_cfg_data;
 	return 0;
 }
@@ -131,11 +132,13 @@ void adf_cfg_dev_remove(struct adf_accel_dev *accel_dev)
 	if (!dev_cfg_data)
 		return;
 
+	down_write(&accel_dev->sysfs.lock);
+	accel_dev->cfg = NULL;
 	down_write(&dev_cfg_data->lock);
 	adf_cfg_section_del_all(&dev_cfg_data->sec_list);
 	up_write(&dev_cfg_data->lock);
 	kfree(dev_cfg_data);
-	accel_dev->cfg = NULL;
+	up_write(&accel_dev->sysfs.lock);
 }
 EXPORT_SYMBOL_GPL(adf_cfg_dev_remove);
 
@@ -353,10 +356,17 @@ int adf_cfg_get_param_value(struct adf_accel_dev *accel_dev,
 			    const char *section, const char *name,
 			    char *value)
 {
-	struct adf_cfg_device_data *cfg = accel_dev->cfg;
+	struct adf_cfg_device_data *cfg;
 	int ret;
 
+	down_read(&accel_dev->sysfs.lock);
+	cfg = accel_dev->cfg;
+	if (!cfg) {
+		up_read(&accel_dev->sysfs.lock);
+		return -ENODATA;
+	}
 	down_read(&cfg->lock);
+	up_read(&accel_dev->sysfs.lock);
 	ret = adf_cfg_key_val_get(accel_dev, section, name, value);
 	up_read(&cfg->lock);
 	return ret;

