Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069616;
	b=dZhXvfCQc7tKuHYfKyrKIBWkixHJCfL41tqjVYXCcWB02Ag+oJg130tTtcuU3AtYEJQm
	 DVtFk1ZAG/2L5/KKGA1gdWxz5y+F6k8XAca84WQ+Hy6GOQ8Br62H0ve3/LLnqWF+/JUtb
	 IZyBcqdyhAEzCfwY1d6xvtmhjDkLWDpDaec++sFIDk7Woix6fG6RJt4wtFwMphjaVqz/T
	 jDCUGkbdeEkFBgc8HrWjr0NWhs2ohD0I9g2HBHZIoVo3xFXEEQ+aL1HcnDR4MUcRf19gb
	 UbFyeCGj/pAMsi2xZ6/llx3wyTBAxmCKfdj9ZTqgc8x/T4UgvDYqPEHCYOkWkFCX6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069616;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ercRlg4iNTK0f+znj+jnv86yEoH5NUkzGbxQng4Q+wk=;
	b=4RMh23RHGJ4rPsMYnCG1owjR0a0Clb0j4Qb0hJ9GR5pmTPUWunzenZSa3KCKinHJj50m
	 msrJrS+KS1MAH2Kci0tVoggiBOXlt9ld6XgAqm1n3+4+aWz9n5lkWHwVTw5/ynXdaziid
	 xzCKpx64uT2YFzFF+XTadTiiwqg6PxmkfzMjcJ53uxYl2L1ZkPOB2VflAOlvoJ3wKgHVe
	 48zKTgfWFBQIQeKL4PoT2VclNJ5Ankyy6SBbZ/9qK6iirg8nB8B0rWlOfDMegoTNYyDxE
	 OEXQ3gHhmyOus5pbHwtQMlmpatugwvziU0rXdaOqYOIKkTBBtHxQ0FIONC7oBFeDZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=wRxJYzMB;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFB8606A31D
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EFB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=wRxJYzMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797069606;
	bh=ercRlg4iNTK0f+znj+jnv86yEoH5NUkzGbxQng4Q+wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wRxJYzMB2J7GhCwVHnI9BNV4UpsMT3UBUfHTuueWBSsd8ZofIuZ37YBfg448UuVZc
	 cv7VJuTvF70uWA9k+iHdiym8RySslVJL+x1qmKf3ZHAoqut2nrUP4LW+KbT4bWOXhB
	 LmKFqSwosMaGrfl+nOeTI/cX2tI+wddwaYG6kKPk=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 38EC44; Sat, 12 Dec 2026 18:00:03 +0800
X-QQ-mid: xmsmtpt1797069603troy0x2hr
Message-ID: <tencent_42C1EBF089D261FFF3F4C5D9FC084312830A@qq.com>
X-QQ-XMAILINFO: Npb+f4q7yCDRvt3SOfVhRLIHuFnUq01DFnzwChgrMVEGuHMiKwv/XC7gWXFTXh
	 E+tsFoSYOkJns+OWEThs68yfbOR9m+AvmB5LwgjJPYP7Ujch8lEfiyE8zqzMnWS17YZFaYYO0DpU
	 /2I+Ar15fLbyJRqf3yMveuxM/b/znUDGE5Yrd9SoFxd8ZgdoCBJIiFnpKYEuNKsS1koYRx5YhguQ
	 V6lRKOk89VO4DkPcMXWVkOiZJU6yMOxL7ke4aTNPhWtzyqdCmni9yXqLJ9Ymwk/suQ7lsx0ODg+p
	 dr33irtyzXDMZQRioHiRphdrtAgMZvtx4W3aY6jHJyUU95GBpQiXUCPce2DPw2Y3uYJenpJZamnF
	 N51oBItUxCSCKDYBAwDqgUFaf1WsH2Llb1vAySUFA4pP1dV3Rs5t0euQl5u9aLt1Gi1umTBsRJve
	 UiHrEoSpXuu2Q5Nj7Qd/+xOVDKrpFKUa3WvhVe5K/NUxPnyXmLH4MYBxdIyae7GnvFtwed9XzSW6
	 nTm/sziDsu0D01tY36zDnjcX3o07xPwJ5JhLSAqk5lWCrneVFOl0vfejItanOscFg95qJPzY6JON
	 mXiz0cOPOEHWPFiRy2BXfaW5jJSn+HbKZ+sSSHXBf26kAOceCb+trtZhzBkqUygvDHx8ppWxZPuU
	 zG8z9rFFju0GO9NX+6ia+w4CZY4Nm2j10Q52kCWOgnLBhOorlyowWvvudKbNG7+XWp4eTIszG+t0
	 HCwefclbJhz8RapqkDar5u3mmOGkLOmyLcbnIjFSi7/7CtfL/ogsODF/h8RpasHT3t/mnCUgMbFm
	 kMPAXKB0YDRu29QtnHL7Fjx0x2cFJ9YG6q/if74KWic9pnG1JkrppWSjPJBhsceGGQJMu2VThAGG
	 4iBEFIEIA8yLWNCmtJL97Zn6W3MUdVYGYsZp/lwzuhzyhFPN44P5RRGYQ+taTGzJ81hQ+rZFW313
	 kSyicw3hcLxjqbHFPpgvU/KsN8mtRPApPNE8XcaYllNnyNSNJgjgP2pgeaI+j2Syxnf2kAyokTeh
	 Gc6VK4iJ/ILRC0k3ukYLg9o6l9Pd0WD6xqDFHnMs8qXFZBvu1CmLhw1A5+QDkh/vI0bH3rckgtpr
	 Kr8l/Co/oUjwvvgK2GhGs965RXWO3aIVL+xNTF
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	sashiko-bot@kernel.org
Subject: [PATCH v2] crypto: qat - fix configuration use-after-free during removal
Date: Sat, 12 Dec 2026 10:00:00 +0000
X-OQ-MSGID: <20261212100000.1535208-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-265020@kernel.org>
References: <sashiko-outbox-265020@kernel.org>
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
returns, so a read or write can race with adf_cfg_dev_remove(). The
remove path frees the configuration before clearing accel_dev->cfg,
allowing a concurrent configuration API to acquire a lock in the freed
object. KASAN reported the following error before the kernel panicked.

  BUG: KASAN: slab-use-after-free in down_read+0x9d/0x300
  Call Trace:
   down_read+0x9d/0x300
   adf_cfg_get_param_value+0x48/0xc0 [intel_qat]
   cfg_services_show+0xfb/0x1c0 [intel_qat]
   dev_attr_show+0x4d/0xc0
   sysfs_kf_seq_show+0x159/0x280

Add a dedicated cfg_lock to protect the lifetime of accel_dev->cfg.
Configuration accessors capture and validate the pointer under cfg_lock,
acquire cfg->lock in the order cfg_lock -> cfg->lock, then release
cfg_lock and use only the captured pointer. Pass that pointer to the
lookup helpers instead of reloading accel_dev->cfg. Removal clears
accel_dev->cfg under cfg_lock, waits for users of the captured object,
and frees it before releasing cfg_lock. A repeated remove therefore
returns without freeing the object twice.

Hold only cfg_lock across debugfs_remove(). Debugfs removal waits for
active readers, which take cfg->lock in qat_dev_cfg_start(). Holding
cfg->lock during this wait can deadlock with a reader behind a queued
configuration writer. Holding cfg_lock keeps the configuration alive.

Initialize cfg_lock in adf_devmgr_add_dev() before returning to a
QAT driver. The 4xxx probe can fail its hw_data allocation before
adf_cfg_dev_add() and enter adf_cleanup_accel(), which calls
adf_cfg_dev_remove(). Initializing the lock in the common add path
covers that cleanup. Duplicate and failed adds do not reinitialize it.

Fixes: d4cfb144f605 ("crypto: qat - expose device config through sysfs for 4xxx")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Changes in v2
- Use a dedicated cfg_lock instead of accel_dev->sysfs.lock.
- Pass the captured configuration pointer to lookup helpers and make
  repeated removal safe.
- Initialize cfg_lock in adf_devmgr_add_dev() to cover early probe
  failures.
- Avoid holding cfg->lock across debugfs_remove().

Tested as root on Linux v7.4-rc6 (292ac9b693fa) with KASAN and
lockdep enabled, using a synthetic PCI device and a kprobe to widen
the race window.

Concurrent configuration reads and writes reproduced the KASAN
use-after-free on the unmodified driver. With this patch, both
tests completed without the reported error.

Also exercised repeated removal, cleanup after a simulated hw_data
allocation failure, and debugfs access concurrent with removal and
configuration writes. The patched runs completed without the reported
errors or deadlocks before guest shutdown.

Testing did not cover physical QAT hardware or unprivileged users.
A reproducer is available privately on request.

 .../intel/qat/qat_common/adf_accel_devices.h    |  1 +
 drivers/crypto/intel/qat/qat_common/adf_cfg.c   | 95 +++++++++++++++-----
 .../crypto/intel/qat/qat_common/adf_dev_mgr.c   |  5 +-
 3 files changed, 77 insertions(+), 24 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_accel_devices.h b/drivers/crypto/intel/qat/qat_common/adf_accel_devices.h
index b77f461e8583..1fba3c971f59 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_accel_devices.h
+++ b/drivers/crypto/intel/qat/qat_common/adf_accel_devices.h
@@ -496,5 +496,6 @@ struct adf_accel_dev {
 	bool is_vf;
 	bool autoreset_on_error;
 	u32 accel_id;
+	struct rw_semaphore cfg_lock; /* protects the lifetime of cfg */
 };
 #endif
diff --git a/drivers/crypto/intel/qat/qat_common/adf_cfg.c b/drivers/crypto/intel/qat/qat_common/adf_cfg.c
index e2ef5284abef..9b0ea80ac97c 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_cfg.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_cfg.c
@@ -80,23 +80,38 @@ EXPORT_SYMBOL_GPL(adf_cfg_dev_add);
 
 void adf_cfg_dev_dbgfs_add(struct adf_accel_dev *accel_dev)
 {
-	struct adf_cfg_device_data *dev_cfg_data = accel_dev->cfg;
+	struct adf_cfg_device_data *dev_cfg_data;
+
+	down_read(&accel_dev->cfg_lock);
+	dev_cfg_data = accel_dev->cfg;
+	if (!dev_cfg_data) {
+		up_read(&accel_dev->cfg_lock);
+		return;
+	}
+	down_read(&dev_cfg_data->lock);
+	up_read(&accel_dev->cfg_lock);
 
 	dev_cfg_data->debug = debugfs_create_file("dev_cfg", 0400,
 						  accel_dev->debugfs_dir,
 						  dev_cfg_data,
 						  &qat_dev_cfg_fops);
+	up_read(&dev_cfg_data->lock);
 }
 
 void adf_cfg_dev_dbgfs_rm(struct adf_accel_dev *accel_dev)
 {
-	struct adf_cfg_device_data *dev_cfg_data = accel_dev->cfg;
+	struct adf_cfg_device_data *dev_cfg_data;
 
-	if (!dev_cfg_data)
+	down_read(&accel_dev->cfg_lock);
+	dev_cfg_data = accel_dev->cfg;
+	if (!dev_cfg_data) {
+		up_read(&accel_dev->cfg_lock);
 		return;
+	}
 
 	debugfs_remove(dev_cfg_data->debug);
 	dev_cfg_data->debug = NULL;
+	up_read(&accel_dev->cfg_lock);
 }
 
 static void adf_cfg_section_del_all(struct list_head *head);
@@ -106,9 +121,16 @@ static void adf_cfg_section_del_all_except(struct list_head *head,
 void adf_cfg_del_all_except(struct adf_accel_dev *accel_dev,
 			    const char *section_name)
 {
-	struct adf_cfg_device_data *dev_cfg_data = accel_dev->cfg;
+	struct adf_cfg_device_data *dev_cfg_data;
 
+	down_read(&accel_dev->cfg_lock);
+	dev_cfg_data = accel_dev->cfg;
+	if (!dev_cfg_data) {
+		up_read(&accel_dev->cfg_lock);
+		return;
+	}
 	down_write(&dev_cfg_data->lock);
+	up_read(&accel_dev->cfg_lock);
 	adf_cfg_section_del_all_except(&dev_cfg_data->sec_list, section_name);
 	up_write(&dev_cfg_data->lock);
 	clear_bit(ADF_STATUS_CONFIGURED, &accel_dev->status);
@@ -126,16 +148,20 @@ void adf_cfg_del_all_except(struct adf_accel_dev *accel_dev,
  */
 void adf_cfg_dev_remove(struct adf_accel_dev *accel_dev)
 {
-	struct adf_cfg_device_data *dev_cfg_data = accel_dev->cfg;
+	struct adf_cfg_device_data *dev_cfg_data;
 
-	if (!dev_cfg_data)
+	down_write(&accel_dev->cfg_lock);
+	dev_cfg_data = accel_dev->cfg;
+	if (!dev_cfg_data) {
+		up_write(&accel_dev->cfg_lock);
 		return;
-
+	}
+	accel_dev->cfg = NULL;
 	down_write(&dev_cfg_data->lock);
 	adf_cfg_section_del_all(&dev_cfg_data->sec_list);
 	up_write(&dev_cfg_data->lock);
 	kfree(dev_cfg_data);
-	accel_dev->cfg = NULL;
+	up_write(&accel_dev->cfg_lock);
 }
 EXPORT_SYMBOL_GPL(adf_cfg_dev_remove);
 
@@ -200,10 +226,9 @@ static struct adf_cfg_key_val *adf_cfg_key_value_find(struct adf_cfg_section *s,
 	return NULL;
 }
 
-static struct adf_cfg_section *adf_cfg_sec_find(struct adf_accel_dev *accel_dev,
+static struct adf_cfg_section *adf_cfg_sec_find(struct adf_cfg_device_data *cfg,
 						const char *sec_name)
 {
-	struct adf_cfg_device_data *cfg = accel_dev->cfg;
 	struct list_head *list;
 
 	list_for_each(list, &cfg->sec_list) {
@@ -215,12 +240,12 @@ static struct adf_cfg_section *adf_cfg_sec_find(struct adf_accel_dev *accel_dev,
 	return NULL;
 }
 
-static int adf_cfg_key_val_get(struct adf_accel_dev *accel_dev,
+static int adf_cfg_key_val_get(struct adf_cfg_device_data *cfg,
 			       const char *sec_name,
 			       const char *key_name,
 			       char *val)
 {
-	struct adf_cfg_section *sec = adf_cfg_sec_find(accel_dev, sec_name);
+	struct adf_cfg_section *sec = adf_cfg_sec_find(cfg, sec_name);
 	struct adf_cfg_key_val *keyval = NULL;
 
 	if (sec)
@@ -252,14 +277,25 @@ int adf_cfg_add_key_value_param(struct adf_accel_dev *accel_dev,
 				const char *key, const void *val,
 				enum adf_cfg_val_type type)
 {
-	struct adf_cfg_device_data *cfg = accel_dev->cfg;
+	struct adf_cfg_device_data *cfg;
 	struct adf_cfg_key_val *key_val, *existing;
 	struct adf_cfg_section *section;
 	int ret = 0;
 
+	down_read(&accel_dev->cfg_lock);
+	cfg = accel_dev->cfg;
+	if (!cfg) {
+		up_read(&accel_dev->cfg_lock);
+		return -ENODATA;
+	}
+	down_write(&cfg->lock);
+	up_read(&accel_dev->cfg_lock);
+
 	key_val = kzalloc_obj(*key_val);
-	if (!key_val)
-		return -ENOMEM;
+	if (!key_val) {
+		ret = -ENOMEM;
+		goto unlock;
+	}
 
 	INIT_LIST_HEAD(&key_val->list);
 	strscpy(key_val->key, key);
@@ -272,13 +308,12 @@ int adf_cfg_add_key_value_param(struct adf_accel_dev *accel_dev,
 	} else {
 		dev_err(&GET_DEV(accel_dev), "Unknown type given.\n");
 		kfree(key_val);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto unlock;
 	}
 	key_val->type = type;
 
-	down_write(&cfg->lock);
-
-	section = adf_cfg_sec_find(accel_dev, section_name);
+	section = adf_cfg_sec_find(cfg, section_name);
 	if (!section) {
 		kfree(key_val);
 		ret = -ENOENT;
@@ -325,13 +360,20 @@ EXPORT_SYMBOL_GPL(adf_cfg_add_key_value_param);
  */
 int adf_cfg_section_add(struct adf_accel_dev *accel_dev, const char *name)
 {
-	struct adf_cfg_device_data *cfg = accel_dev->cfg;
+	struct adf_cfg_device_data *cfg;
 	struct adf_cfg_section *sec;
 	int ret = 0;
 
+	down_read(&accel_dev->cfg_lock);
+	cfg = accel_dev->cfg;
+	if (!cfg) {
+		up_read(&accel_dev->cfg_lock);
+		return -ENODATA;
+	}
 	down_write(&cfg->lock);
+	up_read(&accel_dev->cfg_lock);
 
-	if (adf_cfg_sec_find(accel_dev, name))
+	if (adf_cfg_sec_find(cfg, name))
 		goto unlock;
 
 	sec = kzalloc_obj(*sec);
@@ -353,11 +395,18 @@ int adf_cfg_get_param_value(struct adf_accel_dev *accel_dev,
 			    const char *section, const char *name,
 			    char *value)
 {
-	struct adf_cfg_device_data *cfg = accel_dev->cfg;
+	struct adf_cfg_device_data *cfg;
 	int ret;
 
+	down_read(&accel_dev->cfg_lock);
+	cfg = accel_dev->cfg;
+	if (!cfg) {
+		up_read(&accel_dev->cfg_lock);
+		return -ENODATA;
+	}
 	down_read(&cfg->lock);
-	ret = adf_cfg_key_val_get(accel_dev, section, name, value);
+	up_read(&accel_dev->cfg_lock);
+	ret = adf_cfg_key_val_get(cfg, section, name, value);
 	up_read(&cfg->lock);
 	return ret;
 }
diff --git a/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
index 4e6d860c9a60..ae3ea5ad1a50 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
@@ -195,7 +195,7 @@ int adf_devmgr_add_dev(struct adf_accel_dev *accel_dev,
 			}
 
 			ret = 0;
-			goto unlock;
+			goto init_cfg_lock;
 		}
 
 		map = kzalloc_obj(*map);
@@ -217,6 +217,9 @@ int adf_devmgr_add_dev(struct adf_accel_dev *accel_dev,
 		map->attached = true;
 		list_add_tail(&map->list, &vfs_table);
 	}
+init_cfg_lock:
+	if (!ret)
+		init_rwsem(&accel_dev->cfg_lock);
 unlock:
 	mutex_unlock(&table_lock);
 	return ret;

